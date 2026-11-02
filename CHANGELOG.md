## 1.6.1

* Fixed a regression in 1.6.0 where decorating an object whose namespace forwards `const_missing` elsewhere (e.g. `URI::Generic`) raised NameError [#131, reported by @fanglang]


## 1.6.0

* Don't swallow NameError raised from inside a decorator module while loading it. Previously such an error was silently rescued and the decorator just disappeared

* Decorated objects now `respond_to?` view helper methods via `respond_to_missing?`


## 1.5.1

* Removed unnecessary `ruby2_keywords` call that emits "warning: Skipping set of ruby2_keywords flag" [@t-kinoshita]

* Fixed another warning "assigned but unused variable - view_context_stack"


## 1.5.0

* Don't drop keyword arguments when delegating helper methods via method_missing

* Use ActiveSupport::CurrentAttributes (if available) for storing ViewContext instead of `Thread.current` for better thread safety


## 1.4.1

* Support Ruby 3.2 by `File.exists?` => `File.exist?` in generator [@kyoshidajp]

* A little bit of internal code cleanup


## 1.4.0

* Decorate non-nil objects where `nil?` returns true, namely, ActionText::RichText body [@jamesbrooks]


## 1.3.4

* Support Rails 6.1 [@y-yagi]


## 1.3.3

* Fixed Ruby 2.7 keyword arguments warning [@pocke]


## 1.3.2

* Fixed NameError on ActionController::API controllers without jbuilder enhancement [@kamillle]


## 1.3.1

* Switched back from Ruby's `const_get` to Active Support `constantize` for fetching decorator modules, due to inability to properly detect namespaced decorator [@sinsoku]


## 1.3.0

* Switched from Active Support `constantize` to Ruby's `const_get` when fetching decorator modules

* Switched `config` from ActiveSupport::Configurable to a simple Struct

* Association decoration now propagates from AssociationRelation to spawned Relations (e.g. `@post.comments.order(:id).each`)

* Dropped support for Rails 3.2, 4.0, and 4.1


## 1.2.0

* Decorate values in Hash recursively [@FumiyaShibusawa]


## 1.1.1

* Improved ActionController::API support for Rails 5.0.x [@frodsan]

* Fixed "NameError: undefined local variable or method `view_context'" with ActionController::API or when rendering in controllers


## 1.1.0

* ActionController::API support [@frodsan]

* `ActiveDecorator::Decorator.instance.decorate` now returns the decorated object when the receiver was already a decorated object (it used to return `nil`) [@velonica1997]

* Update decorator_spec.rb syntax to respect RSpec 3 style [@memoht]

* Fixed namespace for TestUnit generator with some refactorings [@yhirano55]
