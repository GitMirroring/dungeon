;;; c4.el --- document fragment index and CRUD       -*- lexical-binding: t; -*-

;; Copyright (C) 2026  Corwin Brust

;; Author: Corwin Brust <corwin@bru.st>
;; Keywords:

;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <https://www.gnu.org/licenses/>.

;;; Commentary:

;; rend, and then rebuild

;;; Code:

;;; c4-doc-type
;;;; typename: string, usually matches a major mode
;;;; get-hunk: function, called with a c4 and (optionally) an lpos-
;;;;           return marker starting after lpos (or the first
;;;;           hunk, when lpos is nil), if any.
;;;; name-file: function, when called with a c4 returns the/a filename


;;; (cl-defstruct c4
;;;; file: string, path/to/file.name (required)
;;;; bufname: string, name for the editing buffer
;;;; lscantime: epoc date (or nil)
;;;; lmodtime: epoc date (or nil)
;;;; fpos: marker, the first position in the file/hunk
;;;; lpos: marker, the last postion within the file/hunk
;;;; parent: c4 (or nil if no parent)
;;;; bedrock: bool, when true (default) hunk cannot be destructured
;;;; hunkpath: string, path/for/fragments (or nil,
;;;;           in which case infered from path of filename)
;; ??
;;;; f2i: hash filename (string) to [marker, marker]
;;;; i2f: hash, marker (uint) to document
;;;; scanqueue: list of files to check
;;;; dirty: alist in the form (MARKER . filename) (or, nil
;;;;        when no regions require update)
;;;;        MARKER is a reference

;; index an existing document

;; see if the document changed on disc

;; create fragments; note, consider async for repetitive disc writes

;; check if a fragment changed on disc

;; check if any fragments changed on disc

;; update fragement from document

;; update document from fragment file contents

;;; create docucment section

;;; replace document section

;;; remove document section


;; maybe..
;;; build document section alternatives from fragments
;;;; "shadow" use existing hunk content for sections not represented
;;    in another frangment set, which may be a super or sub-set
;;;; "template" select section as from a given fragment set
;;
;;;; "excerpt" select from document those sections named in another
;;    fragment set

(provide 'c4)
;;; c4.el ends here
