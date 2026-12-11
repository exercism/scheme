# Instructions

In this exercise you are a big sports fan, and you have just discovered a passion for NBA basketball.
Being new to NBA basketball, you are doing a deep dive into NBA history, keeping track of teams, coaches and their win/loss stats, and comparing them against each other.

As you do not yet have a favorite team, you will also be developing an algorithm to figure out whether to root for a particular team.

You have six tasks to help you develop your proprietary _root-for-a-team_ algorithm.

## 1. Define the coach

Define the `coach` record type, with two fields:

- `name`: the coach's name, a string;
- `former-player?`: whether the coach was a former player, a boolean.

```scheme
(define kerr (make-coach "Steve Kerr" #t))

(coach-name kerr)            ; => "Steve Kerr"
(coach-former-player? kerr)  ; => #t
(coach? kerr)                ; => #t
```

## 2. Define the stats

Define the `stats` record type, with two fields:

- `wins`: the number of games won;
- `losses`: the number of games lost.

```scheme
(define season (make-stats 58 24))

(stats-wins season)    ; => 58
(stats-losses season)  ; => 24
(stats? season)        ; => #t
```

## 3. Define the team

Define the `team` record type, with three fields:

- `name`: the team's name, a string;
- `coach`: the team's coach, a `coach` record;
- `stats`: the team's stats, a `stats` record.

The coach of a team can change, so make the `coach` field mutable.
The other two fields should not be mutable.

```scheme
(define pacers
  (make-team "Indiana Pacers" (make-coach "Larry Bird" #t) (make-stats 58 24)))

(team-name pacers)               ; => "Indiana Pacers"
(coach-name (team-coach pacers)) ; => "Larry Bird"
(stats-wins (team-stats pacers)) ; => 58
```

## 4. Replace the coach

NBA owners being impatient, you found that bad team results would often lead to the coach being replaced.
Define the `replace-coach!` procedure, which takes a team and its new coach, and changes the team's coach to the new one.
Its return value does not matter.

```scheme
(replace-coach! pacers (make-coach "Isiah Thomas" #t))

(coach-name (team-coach pacers))  ; => "Isiah Thomas"
```

## 5. Check for the same team

While digging into the history, you keep a list of teams.
Sometimes you note down the same team twice, at different points of a season, so the two entries can have different stats.

Define the `same-team?` procedure, which takes two teams.
It returns `#t` if they have the same name and their coaches have the same name, whatever their stats; otherwise it returns `#f`.

```scheme
(define lakers-early
  (make-team "Los Angeles Lakers" (make-coach "Pat Riley" #t) (make-stats 20 10)))
(define lakers-late
  (make-team "Los Angeles Lakers" (make-coach "Pat Riley" #t) (make-stats 57 25)))
(define heat
  (make-team "Miami Heat" (make-coach "Pat Riley" #t) (make-stats 57 25)))

(same-team? lakers-early lakers-late)  ; => #t
(same-team? lakers-late heat)          ; => #f
```

## 6. Check if you should root for a team

Having looked at many teams and games, you have come up with an algorithm.
You root for a team if any of these is true:

- the coach's name is "Gregg Popovich";
- the coach is a former player;
- the team's name is "Chicago Bulls";
- the team has won 60 or more games;
- the team has lost more games than it has won.

Define the `root-for-team?` procedure, which takes a team, and returns `#t` if you should root for it, or `#f` if not.

```scheme
(define spurs
  (make-team "San Antonio Spurs" (make-coach "Gregg Popovich" #f) (make-stats 56 26)))

(root-for-team? spurs)  ; => #t
```
