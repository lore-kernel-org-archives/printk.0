Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054850;
	b=nHYPNkVT/nPcy9PkrFw/hefDw744Se2rXY+Nal/aDT3J9AYJJEnVWMFUyMgC0Ns0wedu
	 Oxm9X1VWMp9Hb/Bb3+AA5PEmijJKZp/D9uRB4vxKdlmwzlbSS/dFW8UbrH6PW3ia7xZMi
	 j4r24SND2Kl7KGNut1T2aeRHJHD1ypisFCN5nQhOH5cX/A9Yx+K8LOS5Ej77Ep70jQiNQ
	 I2DvzZ/5eh3XDFpZtKy7zZXHwxlm8VfEI0+Yxh2PxzYBnJ/WbKTbCRrJn49vBcCivRNg1
	 92W7+jgTp+sddZlX/L7YrRsCUp0EaI0yxRydWwyeYb0p9/C88NTfkSgqA1Mq84iJXBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054850;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=nU8BV9YOmcOWrosdJHfzkwDiNNN077g5ltTggInVjHE=;
	b=ouaEHFJGQmVEEaOvDL5g8GQIkCYnmkTEOz82wmzCMXR7zlYI2/4AjHnwovEc5m/H3sth
	 AJ6k6JZkHAQ5XWYSjK6bC+I6ztO75gmpzx4ayk3hKQnhS4JRXXgC8iFd1WmLQSV0taKcZ
	 cV3E2ccMZyCMhBcbt1DAYBnKFimUQyXGygHiWdKJldL93YSyEmFSSKNWmwn9LLosB18nT
	 V/apL/EAb7swH1P11kfh04Xv2+Z8xGk+Lg+exJ/ZLKVqVbvcz6dAytCsKCLClSqwESA+1
	 qxTNwjyEpdgLc6bgh5w+0BOCU/h1rc0KgLz4CPwMl3XJoS7wDhLsP8IqSi2xjlDieng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kwr8eUj5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A963A606A31A;
	Wed, 23 Dec 2026 19:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kwr8eUj5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 811961F000D9;
	Wed, 23 Dec 2026 19:40:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798054850;
	bh=nU8BV9YOmcOWrosdJHfzkwDiNNN077g5ltTggInVjHE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Kwr8eUj5N8M4UMd+1Sdrv5PqABrzgu6ADLYQrmdDmzdQ6krsnknp95U1LWiZH5Gn8
	 OdqEGOI6gKwU4Fuotu6XTpHkRxs8LeqlaP+ymyy29Wa16dpGQTbQ05Z7lTS4T7LLC+
	 NMkqVEy8ZZ1mLYlFH06sGPVYRh8Gnrgpx5ecdJ24y66aEJLSovK3ok6mEwk72Jnmzb
	 qmOS3e8MNL6wkx5DSqfE3mw5GqAvqrZ9fwD+wdZgftJy3l8MYmqqWxDgr/04v4Ohbz
	 AddwRnHjvIa+v8Bq9RrJTyDnyXZwIAHxTjj6yydnj15YyFPSHzJdMI//qKQrQhvXrM
	 UdqLAmP0SfFoA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FC723808236;
	Wed, 23 Dec 2026 19:40:50 +0000 (UTC)
Subject: Re: [GIT PULL] printk for 7.5 without the controversial changes
From: pr-tracker-bot@kernel.org
In-Reply-To: <aywKW2RlP7DJ-Sdu@pathway.suse.cz>
References: <ayqzfj2Z0jcme4Y4@pathway.suse.cz>
 <CAHk-=wgOs=mO_zSA3PH9sgFwh1jmw=Xn=wkjOpd=R3o0=d6jtA@mail.gmail.com>
 <ayvkYvMHUaXayMX8@pathway.suse.cz>
 <CAHk-=wji=o8Sbx+JgFa+yjBAT+9uPttJFYE3OE9zvUW7hzrmnw@mail.gmail.com>
 <aywHlyeD69f-XJBt@pathway.suse.cz> <aywKW2RlP7DJ-Sdu@pathway.suse.cz>
X-PR-Tracked-List-Id: <printk.lists.linux.dev>
X-PR-Tracked-Message-Id: <aywKW2RlP7DJ-Sdu@pathway.suse.cz>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/printk/linux.git tags/printk-for-7.5-without-vsprintf-kallsyms
X-PR-Tracked-Commit-Id: 28cc158d544b38c35614bcdf5b24f24a7881ba7e
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 3106428b4bda8fbcca1a3aeea3e6a3ad3e98e392
Message-Id: <179805484906.1912100.9679684585440596661.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 19:40:49 +0000
To: Petr Mladek <pmladek@suse.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Ogness <john.ogness@linutronix.de>, Sergey Senozhatsky <senozhatsky@chromium.org>, Steven Rostedt <rostedt@goodmis.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Rasmus Villemoes <linux@rasmusvillemoes.dk>, Peter Zijlstra <peterz@infradead.org>, printk@lists.linux.dev, linux-kernel@vger.kernel.org, Kees Cook <kees@kernel.org>
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Wed, 23 Dec 2026 18:52:27 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/printk/linux.git tags/printk-for-7.5-without-vsprintf-kallsyms

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/3106428b4bda8fbcca1a3aeea3e6a3ad3e98e392

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
