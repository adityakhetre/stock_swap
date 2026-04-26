# Watchlist App (Flutter Assignment)

This is a simple watchlist app built using Flutter and the BLoC pattern.
The main goal was to replicate the given UI and implement reordering of stocks in the watchlist.

## What’s implemented

* Watchlist screen with stock list
* Basic UI similar to the provided design
* Edit screen to reorder stocks
* Drag and drop using ReorderableListView
* Delete option in edit mode
* State management using BLoC

## Project structure

The project is organized feature-wise:

```
lib/
  features/watchlist/
    data/        -> model
    bloc/        -> events, state, bloc
    ui/          -> screens
```

## Approach

I used BLoC to separate UI and logic.
All the watchlist data is stored in the bloc state and updated through events.

There are three main events:

* LoadWatchlist
* ReorderWatchlist
* DeleteStock

Reordering is handled using Flutter’s ReorderableListView and updating the list inside the bloc.

## Data

The stock data is static and hardcoded for now.
Each item contains symbol, exchange, price, change, and percentage change.

## Limitations

* No API integration
* Search is not functional
* No local storage
* UI is kept simple and close to reference

## How to run

Clone the repo and run:

```
flutter pub get
flutter run
```

## Notes

The focus was on keeping the code clean and readable, with proper structure and basic BLoC usage.
