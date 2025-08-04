// musicplayer.cpp
#include "musicplayer.h"
#include <QUrl>
#include <QFileInfo>
#include <QRandomGenerator>
#include <QDebug>

MusicPlayer::MusicPlayer(QObject *parent)
    : QObject(parent)
    , m_player(new QMediaPlayer(this))
    , m_audioOutput(new QAudioOutput(this))
    , m_currentIndex(-1)
    , m_shuffle(false)
    , m_repeat(false)
{
    m_player->setAudioOutput(m_audioOutput);
    m_audioOutput->setVolume(0.7f); // Default volume 70%

    connect(m_player, &QMediaPlayer::positionChanged, this, &MusicPlayer::onPositionChanged);
    connect(m_player, &QMediaPlayer::durationChanged, this, &MusicPlayer::onDurationChanged);
    connect(m_player, &QMediaPlayer::playbackStateChanged, this, &MusicPlayer::onPlaybackStateChanged);
    connect(m_player, &QMediaPlayer::mediaStatusChanged, this, &MusicPlayer::onMediaStatusChanged);
}

QString MusicPlayer::currentSong() const
{
    if (m_currentIndex >= 0 && m_currentIndex < m_playlist.size()) {
        return extractFileName(m_playlist.at(m_currentIndex));
    }
    return QString();
}

qint64 MusicPlayer::position() const
{
    return m_player->position();
}

qint64 MusicPlayer::duration() const
{
    return m_player->duration();
}

bool MusicPlayer::isPlaying() const
{
    return m_player->playbackState() == QMediaPlayer::PlayingState;
}

int MusicPlayer::currentIndex() const
{
    return m_currentIndex;
}

QStringList MusicPlayer::playlist() const
{
    QStringList displayNames;
    for (const QString &filePath : m_playlist) {
        displayNames.append(extractFileName(filePath));
    }
    return displayNames;
}

int MusicPlayer::volume() const
{
    return static_cast<int>(m_audioOutput->volume() * 100);
}

bool MusicPlayer::shuffle() const
{
    return m_shuffle;
}

bool MusicPlayer::repeat() const
{
    return m_repeat;
}

void MusicPlayer::playMusic(const QString &filePath)
{
    QString cleanPath = filePath;
    if (cleanPath.startsWith("file:///")) {
        cleanPath = QUrl(filePath).toLocalFile();
    }

    if (!m_playlist.contains(cleanPath)) {
        addToPlaylist(cleanPath);
    }

    int index = m_playlist.indexOf(cleanPath);
    playFromPlaylist(index);
}

void MusicPlayer::pauseMusic()
{
    m_player->pause();
}

void MusicPlayer::resumeMusic()
{
    m_player->play();
}

void MusicPlayer::stopMusic()
{
    m_player->stop();
}

void MusicPlayer::nextSong()
{
    if (m_playlist.isEmpty()) return;

    int nextIndex = getNextIndex();
    playFromPlaylist(nextIndex);
}

void MusicPlayer::previousSong()
{
    if (m_playlist.isEmpty()) return;

    int prevIndex = getPreviousIndex();
    playFromPlaylist(prevIndex);
}

void MusicPlayer::seekTo(qint64 position)
{
    m_player->setPosition(position);
}

void MusicPlayer::addToPlaylist(const QString &filePath)
{
    QString cleanPath = filePath;
    if (cleanPath.startsWith("file:///")) {
        cleanPath = QUrl(filePath).toLocalFile();
    }

    if (!m_playlist.contains(cleanPath)) {
        m_playlist.append(cleanPath);
        emit playlistChanged();
    }
}

void MusicPlayer::removeFromPlaylist(int index)
{
    if (index >= 0 && index < m_playlist.size()) {
        m_playlist.removeAt(index);

        if (index == m_currentIndex) {
            m_currentIndex = -1;
            stopMusic();
        } else if (index < m_currentIndex) {
            m_currentIndex--;
        }

        emit playlistChanged();
        emit currentIndexChanged();
        emit currentSongChanged();
    }
}

void MusicPlayer::clearPlaylist()
{
    m_playlist.clear();
    m_currentIndex = -1;
    stopMusic();
    emit playlistChanged();
    emit currentIndexChanged();
    emit currentSongChanged();
}

void MusicPlayer::playFromPlaylist(int index)
{
    if (index >= 0 && index < m_playlist.size()) {
        m_currentIndex = index;
        m_player->setSource(QUrl::fromLocalFile(m_playlist.at(index)));
        m_player->play();
        emit currentIndexChanged();
        emit currentSongChanged();
    }
}

QString MusicPlayer::formatTime(qint64 milliseconds)
{
    int seconds = static_cast<int>(milliseconds / 1000);
    int minutes = seconds / 60;
    seconds = seconds % 60;
    return QString("%1:%2").arg(minutes).arg(seconds, 2, 10, QChar('0'));
}

void MusicPlayer::setVolume(int volume)
{
    float normalizedVolume = volume / 100.0f;
    m_audioOutput->setVolume(normalizedVolume);
    emit volumeChanged();
}

void MusicPlayer::setShuffle(bool shuffle)
{
    if (m_shuffle != shuffle) {
        m_shuffle = shuffle;
        emit shuffleChanged();
    }
}

void MusicPlayer::setRepeat(bool repeat)
{
    if (m_repeat != repeat) {
        m_repeat = repeat;
        emit repeatChanged();
    }
}

void MusicPlayer::onPositionChanged(qint64 position)
{
    Q_UNUSED(position)
    emit positionChanged();
}

void MusicPlayer::onDurationChanged(qint64 duration)
{
    Q_UNUSED(duration)
    emit durationChanged();
}

void MusicPlayer::onPlaybackStateChanged(QMediaPlayer::PlaybackState state)
{
    Q_UNUSED(state)
    emit isPlayingChanged();
}

void MusicPlayer::onMediaStatusChanged(QMediaPlayer::MediaStatus status)
{
    if (status == QMediaPlayer::EndOfMedia) {
        if (m_repeat) {
            m_player->setPosition(0);
            m_player->play();
        } else {
            nextSong();
        }
    }
}

QString MusicPlayer::extractFileName(const QString &filePath) const
{
    QFileInfo fileInfo(filePath);
    return fileInfo.baseName();
}

int MusicPlayer::getNextIndex()
{
    if (m_playlist.isEmpty()) return -1;

    if (m_shuffle) {
        if (m_playlist.size() == 1) return 0;
        int randomIndex;
        do {
            randomIndex = QRandomGenerator::global()->bounded(m_playlist.size());
        } while (randomIndex == m_currentIndex);
        return randomIndex;
    } else {
        return (m_currentIndex + 1) % m_playlist.size();
    }
}

int MusicPlayer::getPreviousIndex()
{
    if (m_playlist.isEmpty()) return -1;

    if (m_shuffle) {
        return getNextIndex(); // For shuffle, previous is just another random song
    } else {
        return (m_currentIndex - 1 + m_playlist.size()) % m_playlist.size();
    }
}
