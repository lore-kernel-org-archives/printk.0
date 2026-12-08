Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708841;
	b=Pc3vA9gJFGtw5RxyLICZpGGIt+nCGbcVKHPGHgjfQ3u3rdtuveicwn5duZ4cGL3ug8Hl
	 KJ17ZZWRw/dDF8mBxSdeqNlZBcHHaVxBhpeGBVjy8pIsz0AZKWuMMER+XCXQXf2X4IxxQ
	 ZV06SzUlWhO9NDRa19xCmVdsxv49tk8wJf39K7+qXb6DURbEMlYGvpKfCliipdFZwZ7ee
	 US96By8UDpmLSr5EpSJSizKk1DalGFp1AExm6PIuOXsYT9tnxH35bRRDjx2jk6Dk/fEf0
	 rVJm03xU4WriQQI64SyrM29g8cxqE99x9hl5mmSFAoXgPSBjxOCKyvsFwQidxLVRihA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wH9jikjeQJWseb6SC1FH1eTBZWJ4iFC6vmQUvjcGBto=;
	b=TSC8f5fhF936viVhryZbWzfKhtAWbPNBhosAqK/v+LqTtOouevAW2rxCzWdbjPueOyJj
	 +Wt/MG9OnjfcQ7DGgT6kVPqElS/EgxfJbuYcQai/M8ImdiRXChvBS+FwxlpLfXomqQyII
	 Id1JUqPNGnq/B5cI+mSesyZuWhZSDU1fL/xN+1LWgprF8o59OpMZJwCDWo6nwCgQ6Xc/v
	 q+QecYPK1wBclFc+gNqx8MMw4zxvaldHJ76v32fSCviaMcoupx5pKsn27U4oLO8cfx0VW
	 o0+mcN9lirYd/zdo5qLlYQQ9RWBv0Q8f0RARQFOf4E5tvbNUq3SWT2pOxxqgwfCi5Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhoaGIJ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8079606A31D
	for <printk@lists.linux.dev>; Tue,  8 Dec 2026 05:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhoaGIJ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 367E61F0092B;
	Tue,  8 Dec 2026 05:47:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708840;
	bh=wH9jikjeQJWseb6SC1FH1eTBZWJ4iFC6vmQUvjcGBto=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IhoaGIJ5RN0cO/n2UfHE48ifXWqSziv15zB86d8zZZ3bfvnfwg/U5ig7S90HNfVRC
	 M7Ev4usdGad7gMbw0cjX398Zb7wwD/C+VkygyHpiGwPVH5tHKKZF+ZLtww/6yy53Vq
	 FZHx2LRPuRrsDS97S7vvt3pZ1Vw4gYdtN5WeZ13WndWLHNTXVxJ3obKG2ARuAscptL
	 HaOEyDKv+A2/2OJWd3vGUhgXOA2gpxcIxuZT4hljTnqJ19lo9HV2TuuPbyBRR7dsP3
	 L/Z0dFe3fA+s2lM7PYoclTrZ7hvFsxYV9Pt7lZThpEW6EULqxPrbxANkj5wZ2zPQxg
	 VaxLR+JLTD7TQ==
Message-ID: <sashiko-outbox-255825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] proc: consoles: Stop repeating the last console when
 the list changes between reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, pmladek@suse.com, john.ogness@linutronix.de
Cc: rostedt@goodmis.org, senozhatsky@chromium.org, printk@lists.linux.dev, leitao@debian.org
In-Reply-To: <1767f6688c8d5283537b4f6e92689b2116b0f139.1796708058.git.chris@chrisdown.name>
References: <1767f6688c8d5283537b4f6e92689b2116b0f139.1796708058.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:47:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] proc: consoles: missing Fixes trailer referencing commit
  23308ba54dcd
--

commit f752709468994909e68fef977736854d8971a399
Author: Chris Down <chris@chrisdown.name>

> proc: consoles: Stop repeating the last console when the list changes bet=
ween reads
>
> Since commit 0d97bae9abbe ("netconsole: register one console per
> target") in net-next, a console is registered or unregistered every time
> a netconsole target is enabled or disabled through configfs. But this
> can cause inconsistent behaviour like this;
>
>     ttyS0                -W- (EC N  a)    4:64
>     netcons_1churn10     -W- (E  N   )
>     netcons_base0        -W- (E  N   )
>     netcons_base0        -W- (E  N   )
>
> The reason is that when a read() needs more of the list, seq_read_iter()
> calls c_start() with the number of consoles it has shown so far.
> c_start() then counts that many entries from the head of console_list to
> find the next one. However, this only finds the right console if the
> list hasn't changed.
>
> In mainline with one netconsole target enabled this doesn't actually
> even really need a race:
>
>     # cd /sys/kernel/config/netconsole
>     # { cat; echo 1 > t1/enabled; cat; } < /proc/consoles
>     ttyS0                -W- (EC N  a)    4:64
>     netcon0              -W- (E  N   )
>     netcon0              -W- (E  N   )
>
> To fix this, let's show the whole list from a single show() callback, as
> /proc/filesystems does.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

[Severity: Low]
This fixes a bug in the positional c_start()/c_next() traversal originally
introduced when /proc/consoles was added.  Should this include:

  Fixes: 23308ba54dcd ("console: add /proc/consoles")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1767f6688c8d5283537=
b4f6e92689b2116b0f139.1796708058.git.chris@chrisdown.name?part=3D1
