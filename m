Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960579;
	b=eY9AoDLnvEpNGvtro7QvxD7pLEHbz13QcmBh6ZgJy0yfBMFq3lAm5LBgg1543GHxg/JV
	 pACPIRlLX04GSTvVt8AbJi2LO24/FWIKSedbzba4VSyB18P1hL/B9OlWNcfkCPCSZekCe
	 aWvbaygzHGlnKxglvmixShTIuUby2P3NBXhLFcHTNS6Jq+kqXTVhK0yvHycxMfWBaYfJc
	 iGZ5aRmieexYn2vjYGDVHjdS5SrZ+TWj1xDFzlplG6WFe5wIRNYtoQJEQGlmr8kEa58AH
	 NZZScgTfp+bcf3CvtSltbCYyMrvkCfVFCvy4v8efLcRwdJRMWq2suNwoOvXW1eqwpEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=FVmSbPhe05hDY4Z6n8De2unPlOQSG9DfNi/WlM9Ragg=;
	b=Q8NRetYQkgMIlw7qGpWX2QRD3+wiodaoS7Re2SDhQafFckPv+xqM8TvyMVZMKiVLNpk0
	 l0GOHnVxTIf0et+3pV2vaQ09Yfy6qLF8gYohRBcbj8NTr0dJf26Nyti1M+basiuqV6WFL
	 VbZVoMzX0QAJ+Ti5aWpWt6hg9hfH2+FHMj5aIebq2XX7ngdRJQk0jalIvgGY+ZrV3Ny1D
	 k2Zw6n1kIRcM7eONzu4SZg46/jrwk0c14s2MDNqJPUBXV7ibk0AoQTETK86dIKQjR00hJ
	 DQk+gMLDVcln74g1aFaKgaV49jxfmsCM9zL5dtSaeobCcAu0XD6BHr8bgdKokFZ+Sbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EkvPJdlM;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15370606A31A
	for <printk@lists.linux.dev>; Tue, 22 Dec 2026 17:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15370606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EkvPJdlM
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efb90d8790so667080f8f.0
        for <printk@lists.linux.dev>; Tue, 22 Dec 2026 09:29:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797960577; x=1798565377; darn=lists.linux.dev;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FVmSbPhe05hDY4Z6n8De2unPlOQSG9DfNi/WlM9Ragg=;
        b=EkvPJdlMd8MVZh4oPIVKbbEPnKIstN0qQ0ZI+kNEuTtCZY0DXtLyIqNSYP6oyB1YU5
         ERsbuSyRq3pZc1/nn8TkCfwl3nry/QfEcEPD2UIZXlLMdd0iqWOdAHSnnqcKf9yXkExR
         5IrucR+VA3bXbYGHx6pgqebVrw09P7jED/PrA/2po3RED6gUZ9JLWMrKZZznSJBk8OLJ
         hm5HP11GCMF6SVQuwJgxPUw4G/L6xSWWvADQR/DZlT5Tp9UKAqgKbLskhEgWP+faawyj
         9cxJLxgh+dAsHMHQsZlaClOZw18Hwwqiv4IRecSh7SSF/mbqFrI9960R57VIKlPvqfL1
         vKog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960577; x=1798565377;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FVmSbPhe05hDY4Z6n8De2unPlOQSG9DfNi/WlM9Ragg=;
        b=jRChwUn2Mh0G3Z1OgkM9UmrrgOmb7FaKEGLlvPyIQ9VtMyeG7FaCy+VMQrIxNmuiqH
         Tv6I+2LjUFodiMjnc2u6111UFth1TABe4F3swnw+gPG/Ghq7BDY5RsUlgoagZkl3TT/Z
         4co3I/UcxxC41e2Ea+tdzku6zK+VIVmJg1eM+dtNGg0nowuwag8bKhg1JXVQSJjtT5ln
         b7J2cj5+ubipsaWuTohtckBTQyeH3Kc1veXURFWg5LtbNgO84ur9kxB1G0a4gHL/BfZa
         e/N999puJjG68CEDl5KwhtRmhqcEklLuJsfHAByKzGJ31cTPlyAeHFMUIhc3+gC76dmn
         h7tQ==
X-Forwarded-Encrypted: i=1; AL+hErG98UOy8PRK46C1HU+swHqZuS3thfoRHU6x2CFum9BqANXq0DH0T2JL9T4p32YD4gRKw3MFNho=@lists.linux.dev
X-Gm-Message-State: AB4q+uG5EHiEmslr6M7s77ry+WDbAS5Fhb+fGPO/ZJ1XcIUI6VAGQHCE
	K18dERztTukwjTnMFgoKLPy6WJFMhoTTBgS5hUZuJoqR8PHLqb0OLnME+UdfW3liaYk=
X-Gm-Gg: AZFdTZcDYdHtwClk2Vq/rgNlIdTAs/5UlmR1MY7Q+y8Cwj/mXOVWbNXcqbWl96RsyV4
	2Dgs05/JZo9rdeImqT10BntQJnIR+AmWOxrgo+XgbgNLermig+ZcQ6Y0CK68LD1TRAhCWaTGMN5
	sAvmkL+q+WeW39vvaAUp9BKgP15bazaypkga2NuArWCAC8L01vNUd3iJEj9SzhPURXpv3r5s1aC
	ih9fWuO+1d4hXL3mihA+B6KIRqxTOzWlKQMEyLv3jmfgXInts7SjC5gGj6+OllAjfCr7Gdtlpau
	FWMFml8tFk9Gu3LRw2fR2xmosGV+z6fEfPVrRoE/Wjhk2oES1/s/IbH1nT7qCPZvzwu5JbqFMiz
	pSewl6Lbe7nba9WmqUZfNgIzO8g53L+7ydxUBRCtFoCkykr2bJTCdnYVJAg1ltuJxHicqyasmfA
	W7tAoz4HEZTVydK1aM/IPpiI+nmJ1YcCaoN4UKihlsKaBAmYHspo0YHFToiyZJ5J0t1EKMph2dV
	SJcNOE6lMipTGKVJ/Ri+Ti/Wj4s5Boep2RftlTq9KTTbAblrqRQcW2H6QZOENeWPIiTgU1isLDK
	6DmfKSkidoGdSgzGBoEDPvwvwEZCDTPNMchQs1aW0SLXlYQF+2n3
X-Received: by 2002:a05:6000:288b:b0:4f1:382e:8708 with SMTP id ffacd0b85a97d-4f1382e8a30mr3268121f8f.51.1797960577426;
        Tue, 22 Dec 2026 09:29:37 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa57fd65sm5884777f8f.45.2026.12.22.09.29.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:29:37 -0800 (PST)
Date: Tue, 22 Dec 2026 18:29:34 +0100
From: Petr Mladek <pmladek@suse.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: John Ogness <john.ogness@linutronix.de>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Peter Zijlstra <peterz@infradead.org>,
	Petr Mladek <pmladek@suse.com>, printk@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] printk for 7.5
Message-ID: <ayqzfj2Z0jcme4Y4@pathway.suse.cz>
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

please pull the latest printk changes from

  git://git.kernel.org/pub/scm/linux/kernel/git/printk/linux.git tags/printk-for-7.5

================================================================

- Print hashed pointers when symbol names can't be found

- Preserve the sign of seconds in %ptSp

- Prevent infinite spinning for nbcon context under port lock

- Print irqtrace events in emergency section only from lockdep

- Do not skip entries on page border in printk index

- Code and documentation cleanup

----------------------------------------------------------------
Avi Weiss (1):
      printk: Fix skipped entries after index iterator restart

Breno Leitao (1):
      lockdep: Move the emergency section out of print_irqtrace_events()

Chris Down (2):
      docs: filesystems: proc: Document the nbcon flag in /proc/consoles
      docs: filesystems: proc: Clarify the p flag in /proc/consoles

Eliav Farber (1):
      serial: core: Don't spin for nbcon ownership with the port lock held

Hungyu Lin (1):
      lib/vsprintf: Preserve the sign of seconds in %ptSp

Nguyen Ngoc Thang (1):
      printk: annotate the intentional data race on the data block id

Petr Mladek (2):
      Merge branch 'for-7.5-vsprintf-kallsyms' into for-linus
      Merge branch 'for-7.5-uart-lock-fix' into for-linus

Safocl Stollmannovic (1):
      printk: fix duplicate extern declarations

Sebastian Andrzej Siewior (2):
      vsprintf: Don't leak pointers for %ps without KALLSYMS enabled
      kallsyms: Don't leak pointers for unresolved symbols

Zhu Jun (1):
      printk: ringbuffer: Annotate speculative record reads

 Documentation/filesystems/proc.rst |  7 ++++---
 include/linux/printk.h             |  6 +++---
 include/linux/serial_core.h        | 38 ++++++++++++++++++++++++--------------
 kernel/kallsyms.c                  |  2 +-
 kernel/locking/lockdep.c           |  9 ++++-----
 kernel/printk/index.c              |  2 +-
 kernel/printk/printk_ringbuffer.c  | 28 ++++++++++++++++++----------
 lib/tests/printf_kunit.c           | 15 +++++++++++++++
 lib/vsprintf.c                     | 11 +++++++++--
 9 files changed, 79 insertions(+), 39 deletions(-)
