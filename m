Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239885;
	b=jnFDMTmGwk7F6VHsZn2pdAPBcJ7LBRb087cui3o4xEW3EoyX/gcS9iHoh3/PJE1Y0Yaw
	 Wwsqkcif03K/xlHoh4XJlu43FLcmam0J63w2FRCmm0VpaaVYi1P+lvMWq1IO2vu9hKeYp
	 0BnrtePPZe8EggP1pxoSlvmFxPsKn1ZEg57NEh3RThww4QcJggAu8sZIiRZvoK3g2yqOK
	 pUmg+YLGwmSkh6mBSHPGc0iIPZDlv7ODv5qtjQQPISiOy17WqzULAMN8PSwscFmtcaLWo
	 BwUvOlqxj5wURxEkJJS5GuoxQFLTePleSJiedLPvC/uUJeUqCUe/BwePxbIWsIfQu4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mHCqUbKNKj3Qtju1+Nvs1VP4H8Tt1dFgzWU4e2lQMek=;
	b=G7FfQvt8J/pzDzZ/lygTwQ0O3FD3ZBhOpUWa7J5X8oq2vjdGvLx9lyP4TPpCurjsSgsQ
	 K9qml0tDlHCDsRnpohGeuD717/OnjBlFKi0l4TSFoOuXmlk/ijQAip/Z1U0Rsec97C5KK
	 xmvf6aRy/OiBbSyOBOskZZU5g3Uk0CQCY2bBhgO2zwuodP/ZzrZonED0tfQAvXxd3PlJe
	 DaHGMwTR/K4o2d/3rjbU7LfBUz3bhAuAvasQqQdw8WYH/dG7YXr6GfslSQdgLKv0HEoTr
	 349/npumMwY5EYD9/yHw9skw5NHeWouU+IvxGPZodNQUWuP56+eLCXxQpLZeM0piKhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=M42kBEtS;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43721606A6BD
	for <printk@lists.linux.dev>; Mon, 14 Dec 2026 09:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43721606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=M42kBEtS
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2351722f8f.0
        for <printk@lists.linux.dev>; Mon, 14 Dec 2026 01:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797239883; x=1797844683; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mHCqUbKNKj3Qtju1+Nvs1VP4H8Tt1dFgzWU4e2lQMek=;
        b=M42kBEtSHWNKVWAJh2M6bhziYUCBnmik7nPeX6KSB3DZ9VBd3Jx36A354QEB7zJVDO
         VaRKwrVonbfVvMkFjO55vpWovL0dkH7Zx6RhG9ofgXz/9oE9v3DRM9q5h1nMCahbb0TS
         eoTbqDs4R9gxSyyNluxpBMwMfGAa8BLcfPq9jWrxB9velzSpyXgvAe5GXcKbSf6bdo3i
         DW9hTG8oXlWP8+guKleLUkV/323f+vZZucKo5m0HQ457geLZ4OzGH2Xbn/5da5gX+dtO
         rAI0cnF2QA/FC7j5Hhe3vWn+maglAdG6Qzk2Z9JGGjASeUU9ZlFqGjqdrC0/fcdPX+Nz
         PA2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239883; x=1797844683;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mHCqUbKNKj3Qtju1+Nvs1VP4H8Tt1dFgzWU4e2lQMek=;
        b=QhXI8FLNOyhbTdEf2wXOknLkPzuT/DVEPDZj/gzTXMMPhrnbOcyiHEaPN9Z/BwAsNc
         8D7DolBPg/MkudxIaZFnl5zhqDY03K3/zpv9F5+7B/YuywaJD51DiclAe+Rk38xk65pC
         s0pSMFN16BfyefZlC155Y2c00mj/ivoNZh1bYE3+eekmn2r858GBoarYUW2Q3gA0QPnE
         6jbabS6UCzvUXHSz+2ZN+uTDzZcNd2ITx3KnIyMiMe6dW7mSWvXa4QrUDWOTKVRf/mHk
         LNT4kkrT04IrE+bD5VZHOzT0N7/6yclG9Iho8RqgzVqrllkwmt5PvdNCysVAAiQYx2B1
         3YyA==
X-Forwarded-Encrypted: i=1; AL+hErFndgSO6BmKwMBFWGqa/sw176oq5wTMq81uRREASqwKrWDIu475uM5Z4xXIbg79Op4bJzOgsvI=@lists.linux.dev
X-Gm-Message-State: AB4q+uFyI20eLFoVh6s0exDq+676Wb1A+nFRNUf5pazwUD3d3QhwqVqF
	7/Yssxn4WWJMoanusImR2fRcrYTl62ZkAaButi6XKN1bUrWmJrQzjGxVKamhbWauKZM=
X-Gm-Gg: AZFdTZd6NjXR56JGYQwZyHZ0QFb+FhHd6GXKrfT1GdLnbpbSIhGyZJGN6GW5v5vBMLL
	wZ1Lb4ndzNMKQIL9j3VjrQknf3fEv1TvGgGqY2fBNpiOKz/3DAtcHUHBX26wUTPl/c21lhANKum
	vfTLuyjhRUb9FJE2790KnpfQW5OzGPen1O6CTPAdGl4ThQpKL4Z2BQutaB2gVUyzkjfbn2AA6Gf
	6uBxdTRun0CV34m89Gv/mzUoYQfsTkaLUHGLeKxLn99Hr1vyqWV1A4ZXtAQzTpH+ZF3VvQa49TT
	z5AW0AWwwPPrmcWNco0abHrpydEK6rxWIZg16rgj4UuMPe+R0XXuxZltshtWZeeY04s1MbJrL3l
	LirNAV/kTFwBwkAO4oP10nDTGs2h8znYzk/2hg9P4Mqr7/lWak+i0IxvAIvaL/RC2TpFZhl9zp6
	4OzC+P+e9iSrBQmE3p3gRVeplMuN6At4rO/NimsDtd4dq1Q1ien0Uol0OBQJKtnXh7bQ9mS4HwW
	Us2T1ZJitOUQX/blJTO1ApJny1IV3q/jCYTTxrGvPSCTIa7ub3gTC2djmSkedc6VZ3HR6skUTrm
	vZNujiyBdLPMYfaOffMa
X-Received: by 2002:a05:6000:299c:20b0:4e4:64f9:46d6 with SMTP id ffacd0b85a97d-4e55aca4cc5mr6672796f8f.49.1797239882529;
        Mon, 14 Dec 2026 01:18:02 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261738sm9121107f8f.52.2026.12.14.01.18.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:18:02 -0800 (PST)
Date: Mon, 14 Dec 2026 10:17:59 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>, printk@lists.linux.dev,
	kernel-team@meta.com, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v2 2/2] docs: filesystems: proc: Clarify the p flag in
 /proc/consoles
Message-ID: <ax-0R3_GTII-Jh9-@pathway>
References: <cover.1797013080.git.chris@chrisdown.name>
 <1de6ae907b4376064c17eb9220b0de395baa4e25.1797013080.git.chris@chrisdown.name>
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
In-Reply-To: <1de6ae907b4376064c17eb9220b0de395baa4e25.1797013080.git.chris@chrisdown.name>

On Fri 2026-12-11 13:34:17, Chris Down wrote:
> The current description doesn't say what CON_PRINTBUFFER does. The flag
> makes a console replay the existing printk backlog when it is
> registered, and register_console() clears it on the preferred console if
> a boot console was already registered, which is why p can be absent.
> Describe the behaviour instead.
> 
> Suggested-by: John Ogness <john.ogness@linutronix.de>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Petr Mladek <pmladek@suse.com>

Best Regards,
Petr
