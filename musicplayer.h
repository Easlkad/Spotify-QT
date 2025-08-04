#ifndef MUSICPLAYER_H
#define MUSICPLAYER_H

#include <QObject>
#include <QString>
#include <QStringList>
#include <QMediaPlayer>
#include <QAudioOutput>
#include <QTimer>
#include <QUrl>

class MusicPlayer : public QObject
{
    Q_OBJECT



public:
    explicit MusicPlayer(QObject *parent = nullptr);

    Q_INVOKABLE QString currentSong() const;
    Q_INVOKABLE qint64 position() const;
    Q_INVOKABLE qint64 duration() const;
    Q_INVOKABLE bool isPlaying() const;
    Q_INVOKABLE int currentIndex() const;
    Q_INVOKABLE QStringList playlist() const;
    Q_INVOKABLE int volume() const;
    Q_INVOKABLE bool shuffle() const;
    Q_INVOKABLE bool repeat() const;

    Q_INVOKABLE void playMusic(const QString &filePath);
    Q_INVOKABLE void pauseMusic();
    Q_INVOKABLE void resumeMusic();
    Q_INVOKABLE void stopMusic();
    Q_INVOKABLE void nextSong();
    Q_INVOKABLE void previousSong();
    Q_INVOKABLE void seekTo(qint64 position);
    Q_INVOKABLE void addToPlaylist(const QString &filePath);
    Q_INVOKABLE void removeFromPlaylist(int index);
    Q_INVOKABLE void clearPlaylist();
    Q_INVOKABLE void playFromPlaylist(int index);
    Q_INVOKABLE QString formatTime(qint64 milliseconds);
    Q_INVOKABLE void setVolume(int volume);
    Q_INVOKABLE void setShuffle(bool shuffle);
    Q_INVOKABLE void setRepeat(bool repeat);

signals:
    void currentSongChanged();
    void positionChanged();
    void durationChanged();
    void isPlayingChanged();
    void currentIndexChanged();
    void playlistChanged();
    void volumeChanged();
    void shuffleChanged();
    void repeatChanged();

private slots:
    void onPositionChanged(qint64 position);
    void onDurationChanged(qint64 duration);
    void onPlaybackStateChanged(QMediaPlayer::PlaybackState state);
    void onMediaStatusChanged(QMediaPlayer::MediaStatus status);

private:
    QMediaPlayer *m_player;
    QAudioOutput *m_audioOutput;
    QStringList m_playlist;
    int m_currentIndex;
    bool m_shuffle;
    bool m_repeat;

    QString extractFileName(const QString &filePath) const;
    int getNextIndex();
    int getPreviousIndex();
};

#endif // MUSICPLAYER_H
