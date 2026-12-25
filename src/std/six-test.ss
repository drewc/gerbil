;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        :std/six)
(export six-test)

(defrules twice ()
  ((_ e) \(\e * 2)))

(def six-test
  (test-suite "test :std/six"
    (test-case "literals and operators"
      (check \3+4 => 7)
      (check \"str" => "str")
      (check \(1 + 2 * 3) => 7)
      (check \(2 ** 10) => 1024)
      (check \(7 // 2) => 3)
      (check \(1 << 4) => 16)
      (check \(1 + 2 * 3 == 7 && 4 > 3) => #t)
      (check \(1 == 2 ? "yes" : "no") => "no")
      (check \[1+2, \(+ 3 4), 5+6] => [3 7 11]))
    (test-case "variables"
      (def x 10)
      (check \x*2+1 => 21)
      (check (let ((x 1)) \x+1) => 2)
      (let (n 0)
        (check \(n += 5) => 5)
        (check \(n++) => 5)
        (check n => 6)))
    (test-case "vectors"
      (def v (vector 1 2 3))
      (check \(v[1] = 20) => 20)
      (check v => #(1 20 3))
      (check \v[2] => 3))
    (test-case "calls and procedures"
      (check \max(1, 3, 2) => 3)
      (check (map \function (x) { return x*x; } [1 2 3]) => [1 4 9])
      (check \map(function (x) { return x+1; }, [1, 2]) => [2 3]))
    (test-case "gerbil expressions"
      (def calls [])
      (def (f) (set! calls (cons 'f calls)) 1)
      (def (g) (set! calls (cons 'g calls)) 2)
      (check \(1 == 1 ? \(f) : \(g)) => 1)
      (check calls => '(f))
      (let (l [7 8])
        (check \(1 : \(cdr l)) => [1 8]))
      (let (y 21)
        (check (twice y) => 42)))))
