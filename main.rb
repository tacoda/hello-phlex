require 'phlex'

class Nav < Phlex::HTML
  def view_template
    nav(class: "main-nav") {
      ul {
        li { a(href: "/") { "Home" } }
        li { a(href: "/about") { "About" } }
        li { a(href: "/contact") { "Contact" } }
      }
    }
  end
end

class HelloWorld < Phlex::HTML
  def view_template
    h1 { "👋 Hello World!" }
  end
end

class Hello < Phlex::HTML
  def initialize(name:)
    @name = name
  end

  def view_template
    h1 { "👋 Hello #{@name}!" }
  end
end

class CardYield < Phlex::HTML
  def view_template
    article(class: "drop-shadow") {
      yield
    }
  end
end

class Card < Phlex::HTML
  def view_template(&)
    article(class: "drop-shadow", &)
  end
end

class Greeting < Phlex::HTML
  def view_template
    div(data: { controller: "hello" }) {
      h1(class: "text-xl font-bold") { "👋 Hello World!" }
      h1(foo_bar: "hello") { "👋 Hello World!" }
      h1("foo_bar" => "hello") { "👋 Hello World!" }
    }
  end
end

class ChannelControls < Phlex::HTML
  def view_template
    input(
      value: "1",
      name: "channel",
      type: "radio",
      checked: true
    )

    input(
      value: "2",
      name: "channel",
      type: "radio",
      checked: false
    )
  end
end

class TemplateExample < Phlex::HTML
  def view_template
    template_tag {
      img src: "hidden.jpg", alt: "A hidden image."
    }
  end
end

class Heading < Phlex::HTML
  def view_template
    h1 do
      strong { "Hello " }
      plain "World!"
    end
  end
end

class Links < Phlex::HTML
  def view_template
    a(href: "/") { "Home" }
    whitespace
    a(href: "/about") { "About" }
    whitespace
    a(href: "/contact") { "Contact" }
    comment { "Hello" }
    tokens("a", "b", "c")
    tokens(
      -> { true } => "foo",
      -> { false } => "bar"
    )
  end
end

class Link < Phlex::HTML
  def initialize(text, to:, active:)
    @text = text
    @to = to
    @active = active
  end

  def view_template
    a(href: @to, class: tokens("nav-item",
        active?: "active")) { @text }
  end

  private

  def active? = @active
end

class TokensExample < Phlex::HTML
  def view_template
    nav {
      ul {
        li { render Link.new("Home", to: "/", active: true) }
        li { render Link.new("About", to: "/about", active: false) }
      }
    }
  end
end

class LinkClasses < Phlex::HTML
  def initialize(text, to:, active:)
    @text = text
    @to = to
    @active = active
  end

  def view_template
    a(href: @to, **classes("nav-item",
      active?: "active")) { @text }
  end

  private

  def active? = @active
end

class ClassesExample < Phlex::HTML
  def view_template
    nav {
      ul {
        li { render Link.new("Home", to: "/", active: true) }
        li { render Link.new("About", to: "/about", active: false) }
      }
    }
  end
end

class CardSlot < Phlex::HTML
  def view_template(&)
    article(class: "card", &)
  end

  def title(&)
    div(class: "title", &)
  end

  def body(&)
    div(class: "body", &)
  end
end

class CardExample < Phlex::HTML
  def view_template
    render CardSlot.new do |card|
      card.title do
        h1 { "Title" }
      end

      card.body do
        p { "Body" }
      end
    end
  end
end

class List < Phlex::HTML
  include Phlex::DeferredRender

  def initialize
    @items = []
  end

  def view_template
    if @header
      h1(class: "header", &@header)
    end

    ul do
      @items.each do |item|
        li { render(item) }
      end
    end
  end

  def header(&block)
    @header = block
  end

  def with_item(&content)
    @items << content
  end
end

class ListExample < Phlex::HTML
  def view_template
    render List.new do |list|
      list.header do
        "Header"
      end

      list.with_item do
        "One"
      end

      list.with_item do
        "two"
      end
    end
  end
end

class Example < Phlex::HTML
  def before_template
    h1 { "Before" }
    super
  end

  def view_template
    render HelloWorld.new
    render Hello.new(name: "Bob")
    render Nav.new
    render(CardYield.new) {
      h1 { "👋 Hello!" }
    }
    render(Card.new) {
      h1 { "👋 Hello again!" }
    }
    render Greeting.new
    render ChannelControls.new
    render TemplateExample.new
    render Heading.new
    render Links.new
    render TokensExample.new
    render ClassesExample.new
    render CardExample.new
    render ListExample.new
  end

  def after_template
    super
    h3 { "After" }
  end
end

puts Example.new.call
