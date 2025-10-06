#ifndef SPEEDGAUGE_H
#define SPEEDGAUGE_H

#include <QObject>
#include <QString>

class SpeedGauge : public QObject
{
    Q_OBJECT

public:
    explicit SpeedGauge(QObject *parent = nullptr);

    Q_INVOKABLE void setSpeed(int value);               // تعيين السرعة
    Q_INVOKABLE int getSpeed() const;                   // الحصول على السرعة الحالية
    Q_INVOKABLE void increaseSpeed(int step = 10);      // زيادة السرعة
    Q_INVOKABLE void decreaseSpeed(int step = 10);      // تقليل السرعة
    Q_INVOKABLE void setGaugeColor(const QString &color); // تغيير لون نصف الدائرة
    Q_INVOKABLE void resetGauge();                      // إعادة ضبط العدّاد

private:
    int m_speed;
    QString m_gaugeColor;

signals:
    void speedChanged(int newSpeed);   // لو حابب تربطه بالـ QML
    void gaugeColorChanged(const QString &color); // لو حابب ترسل اللون للـ QML
};

#endif // SPEEDGAUGE_H
