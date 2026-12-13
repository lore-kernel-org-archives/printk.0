Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135457;
	b=iSyRO8zi02XpZm0gj+1nYlaDW6IdoXV/W27S3/RlKyN3B3qhHx/FWS1n/Ro/Avj8jr5+
	 4Lv+MW5PEPnupyd36ysi29ua+6csmDaDyZ8lixbQb5i+MFTkzYd2IlRbZcVikK1d3l/Lw
	 tLrSYJ4SY6WAiBpE40Rn3mxDI3rylVss8FzZRRpGQwzQelK+/hq/cJX0pwOs67v8I+W0y
	 vCEpdC/SrmEZRL6DiwD/IxtSp3eaxIrCWzSgTOLiIlqoC6TqD7r1uIZztPhlOKNYcUwZt
	 +ZM5c9KWA+7YMMe49y+VMu+PUkBWDO2gzrAepAExZ+fY8eNYjO4cUGn92ONOzKL3+uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135457;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=Jmyrp6+FCpI/HPFgWhwmtuktnUMV6NNazPyu2AM5354=;
	b=ZrGB4s7aSRhz6x8nxbhBahZcCAejpAoTWlwmxInY7VWTgKpzcnyqbcc0UqWIC9fpKFT3
	 mUPtKo2c+HwsBbJFrVoKy8OM2dhosDOH6hJv9DdY07h3uCYKULHvf96nzBLqLXuifL5A5
	 4EiPV1jDAnTTCBDKP4wqsn62QrVOkh5jXSG69x9foNyb47vSi5pIjGVMQAYfMJitK/Mte
	 kXZUSIBhYae7rEBfHwIBaqX2990sJFVdCOyG0tbud8FW50kMFpPY7DpKgFgZSvjY/4XK4
	 MNFFBSAHTTm9C/TVrc26Xcqoaj0apMR42Gr3AfZi7kRWj0dzv29Ga4mfV6tX6FyNy5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=H6G8dxXy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BGWIN6gD;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B73606A31D
	for <printk@lists.linux.dev>; Sun, 13 Dec 2026 04:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=H6G8dxXy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BGWIN6gD
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797135448;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Jmyrp6+FCpI/HPFgWhwmtuktnUMV6NNazPyu2AM5354=;
	b=H6G8dxXyVwGvuXIFwgcFQSVtg2Vi8UOz7mtf3zexX5NW1NnDtLgpH7Rts/WtFKLyaZA1Di
	Kxrz05cippJNMeJzgbGPtyDZgPFNQNdvr02hiyS96243KbhMizYDiAcnFjxPf5/GrbZKGc
	4xWpPzHuqsfuIslQHtinipImEuNNVm8qK/Ry55PwWThbtGpYOmGRn5MoSH2HtAW0JRXV8N
	kiV7K3iiXEhVNQSkSZdqYWM25fqmtNucDI+1RI+FQxK0wkv1/29fEPsLU5puwopI4HST12
	QLXYTcE80MKYa6emEsvNL5QyxkRk25oZZB8ykN/C4SCMdshJyhYpAGdSt0OnpQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797135448;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Jmyrp6+FCpI/HPFgWhwmtuktnUMV6NNazPyu2AM5354=;
	b=BGWIN6gD9WlqsMmGrO4DkbfqnmL9nF/+BtnGdoqzERoLBvrQDve1WYqpwEw62vVroEKyu0
	KqCy8OAWbzuXkWDg==
To: Petr Mladek <pmladek@suse.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Breno Leitao <leitao@debian.org>,
	printk@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Rio <rioo.tsukatsukii@gmail.com>,
	Bradley Morgan <brads@mainlining.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Aaron Tomlin <atomlin@atomlin.com>,
	Gal Pressman <gal@nvidia.com>,
	Alessandro Carminati <acarmina@redhat.com>,
	Pnina Feder <pnina.feder@mobileye.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Dave Young <ruirui.yang@linux.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Bradley Morgan <include@grrlz.net>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	"Cen Zhang (Microsoft)" <blbllhy@gmail.com>,
	Petr Pavlu <petr.pavlu@suse.com>,
	kexec@lists.infradead.org,
	Gustavo Luiz Duarte <gustavold@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: [PATCH printk v5 0/8] Introduce policies for unsafe flushing
Date: Sun, 13 Dec 2026 05:19:22 +0106
Message-ID: <20261213041727.551897-1-john.ogness@linutronix.de>
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

v4 is here [0].

Until now unsafe flushing is only performed at the very end of
panic(), before entering the infinite loop. For other situations
(such as panic-kexec or panic-reboot or emergency-reboot) no
unsafe flushing is performed. The reasoning for this is because
an unsafe flush could lead to fireworks, which could prevent the
kexec or reboot from occurring.

However, some users may be willing to take on such risks in order
to see panic output. Indeed, for the netconsole (which does not
support safe atomic printing) it is a regression that such unsafe
printing does not occur [1].

This series adds unsafe flushing policy flags per-console to
allow individual consoles to perform unsafe flushing for such
scenarios. The unsafe flushing is hard-code-enabled for the
netconsole in patch 8/8. The justification is that this is not
less safe than the legacy netconsole.

Later these policy flags could be easily exposed to userspace
via /sys/class/consoles/, once the sysfs per-console interface
is available.

The first 5 patches have no functional changes.

Patches 6 and 7 have no functional changes because no drivers
use the new policies yet.

Changes since v4:

- Lots of renaming:

  enum nbcon_unsafe_flush_flags -> enum nbcon_unsafe_flush_policy
  NBCON_PANIC_RESTART_FLUSH     -> NBCON_UF_POLICY_PANIC_RESTART
  NBCON_EMERGENCY_RESTART_FLUSH -> NBCON_UF_POLICY_EMERGENCY_RESTART
  PR_FLUSH_RUNTIME              -> PR_FLUSH_REASON_RUNTIME
  PR_FLUSH_RESTART              -> PR_FLUSH_REASON_RESTART
  PR_FLUSH_HANG                 -> PR_FLUSH_REASON_HANG
  __console_is_usable()         -> console_is_usable_unsafe()
  nbcon_allow_unsafe()          -> nbcon_check_unsafe()
  console.allow_unsafe_policy   -> console.unsafe_flush_policy
  local unsafe_policy           -> local uf_policy

- Remove nbcon_is_unsafe_usable(). Use console_is_usable_unsafe()
  directly instead.

- Let nbcon_check_unsafe() set @allow_unsafe_takeover.

John Ogness

[0] https://lore.kernel.org/lkml/20261121163557.963029-1-john.ogness@linutronix.de
[1] https://lore.kernel.org/lkml/20260915100140.3631650-1-ryan.roberts@arm.com

John Ogness (8):
  printk: Introduce and specify flush reasons
  printk: nbcon: Move unsafe takeover check to higher level
  printk: Move unsafe takeover check out of console_is_usable()
  printk: nbcon: Use @reason instead of global variable to check flush
    policy
  printk: nbcon: Expand unsafe takeover check for general unsafe
  console: Support unsafe flushing for panic/emergency restarts
  printk: Add unsafe flush points for panic+kexec and emergency_restart
  netconsole: Perform unsafe flushing on panic and emergency restart

 drivers/net/netconsole.c |   2 +
 include/linux/console.h  |  46 ++++++++++++++---
 include/linux/printk.h   |  21 +++++++-
 kernel/crash_core.c      |   1 +
 kernel/panic.c           |   2 +-
 kernel/printk/nbcon.c    | 103 ++++++++++++++++++++++++++++-----------
 kernel/reboot.c          |   1 +
 7 files changed, 137 insertions(+), 39 deletions(-)


base-commit: 3678834b387de9c9bb796275bf505a17a5bcbed9
-- 
2.47.3

