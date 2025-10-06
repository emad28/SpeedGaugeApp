#include "SpeedGauge.h"
// Function list for Speed Gauge Backend Usage:

// void setSpeed(int value);
//    → تغيّر سرعة المؤشر الرقمية على العدّاد (0 → 240)

// int getSpeed();
//    → ترجع السرعة الحالية للعداد

// void increaseSpeed(int step);
//    → تزود السرعة بمقدار معين (مثلاً 10)

// void decreaseSpeed(int step);
//    → تقلل السرعة بمقدار معين (مثلاً 10)

// void setGaugeColor(const std::string &color);
//    → تغيّر لون نصف الدائرة (gauge color)

// void resetGauge();
//    → ترجع السرعة للصفر وتثبت لون الدائرة للأولي
// gauge->setSpeed(120);
// gauge->increaseSpeed(10);
// gauge->decreaseSpeed(5);
// gauge->setGaugeColor("red");
// gauge->resetGauge();


SpeedGauge::SpeedGauge(QObject *parent)
    : QObject(parent), m_speed(0), m_gaugeColor("#1F2833")
{
}

// تعيين السرعة الجديدة
void SpeedGauge::setSpeed(int value)
{
    if (m_speed != value) {
        m_speed = value;
        emit speedChanged(m_speed);
    }
}

// الحصول على السرعة الحالية
int SpeedGauge::getSpeed() const
{
    return m_speed;
}

// زيادة السرعة بخطوة محددة (افتراضي 10)
void SpeedGauge::increaseSpeed(int step)
{
    setSpeed(qMin(m_speed + step, 240));
}

// تقليل السرعة بخطوة محددة (افتراضي 10)
void SpeedGauge::decreaseSpeed(int step)
{
    setSpeed(qMax(m_speed - step, 0));
}

// تغيير لون نصف الدائرة
void SpeedGauge::setGaugeColor(const QString &color)
{
    if (m_gaugeColor != color) {
        m_gaugeColor = color;
        emit gaugeColorChanged(m_gaugeColor);
    }
}

// إعادة ضبط العدّاد للسرعة صفر ولون افتراضي
void SpeedGauge::resetGauge()
{
    setSpeed(0);
    setGaugeColor("#1F2833");
}
