/-  *grove, c0=contacts-0
/+  c=contacts, *test
/=  grove-agent  /app/grove
|%
::  Nonempty legacy groups must remain a full set when passed to +run:in.
++  test-contact-groups
  =|  old=contact-0:c0
  =.  groups.old  (silt `(list [@p @tas])`~[[~zod %one] [~nec %two]])
  =/  con  (contact:from-0:c old)
  ;:  weld
    (expect-eq !>(old) !>((contact:to-0:c con)))
    %+  expect-eq
      !>(*contact-0:c0)
    !>((contact:to-0:c (contact:from-0:c *contact-0:c0)))
  ==
::  Exercise real Gall lifecycle code, including saved file bytes after reload.
++  test-file-lifecycle
  =/  ag  +:~(on-init grove-agent *bowl:gall)
  =^  cards  ag
    (on-poke:ag %grove-action !>(`action`[%upload [~ 0v408] '408-test.txt' %txt [5 'hello'] ~]))
  =/  original  on-save:ag
  ::  A retry with the same id must not replace the bytes or metadata.
  =^  cards  ag
    (on-poke:ag %grove-action !>(`action`[%upload [~ 0v408] 'retry.txt' %txt [3 'bad'] ~]))
  =/  retry-test  (expect-eq original on-save:ag)
  =/  before  (on-peek:ag /x/files)
  =^  cards  ag  (~(on-load grove-agent *bowl:gall) original)
  =/  reload-test  (expect-eq original on-save:ag)
  =/  peek-test  (expect-eq !>(before) !>((on-peek:ag /x/files)))
  =^  cards  ag
    (on-poke:ag %grove-action !>(`action`[%set-description 0v408 'Works on 408']))
  =^  cards  ag
    (on-poke:ag %grove-action !>(`action`[%delete 0v408]))
  ;:  weld
    retry-test
    reload-test
    peek-test
    (expect-eq !>(``json+!>(`json`[%n '0'])) !>((on-peek:ag /x/count)))
  ==
--
