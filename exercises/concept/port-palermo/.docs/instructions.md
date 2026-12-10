# Instructions

The port of Palermo is a busy harbor, with a lot of ships coming and going.
For a long time it has used a manual system to keep track of the ships in the harbor.
That system makes a lot of mistakes, so the harbor chief has decided to replace it with a computer system.
The chief has hired you to write it.

The system has to handle identifiers for ports and for ships.
The system compares identifiers, but never changes them, so it stores them as symbols.

## 1. Create the identifier for Palermo

The identifier of a port is the first four letters of its name, in uppercase.

Define `palermo-identifier` as the identifier of the port of Palermo, the symbol `PALE`:

```scheme
palermo-identifier
; => PALE
```

## 2. Get the identifiers of other ports

The system also handles other ports, and should work out their identifiers from their names.

Define the `port-identifier` procedure, which takes the name of a port as a string, `name`, and returns its identifier as a symbol.
The name may be in any case, and always has at least four letters.

```scheme
(port-identifier "Hamburg")
; => HAMB
```

## 3. Find the cargo of a ship

The identifier of a ship is a symbol made of two parts: three uppercase letters for the cargo the ship carries, then three digits that are unique to the ship.

Define the `ship-cargo` procedure, which takes the identifier of a ship, `ship-id`, and returns its cargo as a symbol:

```scheme
(ship-cargo 'OIL123)
; => OIL
```

## 4. Decide which terminal a ship should dock at

The port has two terminals.
A ship carrying oil (`OIL`) or gas (`GAS`) docks at terminal `A`, and every other ship docks at terminal `B`.

Define the `terminal` procedure, which takes the identifier of a ship, `ship-id`, and returns the terminal as a symbol:

```scheme
(terminal 'OIL123)
; => A

(terminal 'CAR786)
; => B
```

## 5. Check a port identifier

Data from other ports sometimes has mistakes in it.

Define the `valid-identifier?` predicate, which takes any value, `value`.
It returns `#t` if the value is a symbol of exactly four characters, with no lowercase letters, and `#f` otherwise.

```scheme
(valid-identifier? 'PALE)
; => #t

(valid-identifier? "PALE")
; => #f

(valid-identifier? 'Pale)
; => #f
```
