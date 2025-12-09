#include <SFML/Graphics.hpp>

using namespace sf;

int main()
{
#if defined(SFML_VERSION_MAJOR) && SFML_VERSION_MAJOR >= 3
    RenderWindow window(VideoMode(Vector2u{600u, 400u}), "SFML Rectangle");
#else
    RenderWindow window(VideoMode(600, 400), "SFML Rectangle");
#endif

    RectangleShape rect(Vector2f(200.f, 120.f));
    rect.setFillColor(Color::Yellow);
    rect.setPosition(Vector2f(150.f, 140.f));

    while (window.isOpen())
    {
#if defined(SFML_VERSION_MAJOR) && SFML_VERSION_MAJOR >= 3
    while (auto e = window.pollEvent())
    {
        const Event& event = *e;
        if (event.is<Event::Closed>())
        window.close();
    }
#else
    Event event;
    while (window.pollEvent(event))
    {
        if (event.type == Event::Closed)
        window.close();
    }
#endif

        window.clear(Color::White);
        window.draw(rect);
        window.display();
    }

    return 0;
}
