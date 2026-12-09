Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851611;
	b=F3XtZyPu9ZM2txHmx0RsEuGd73OaybmaXoAsC8RWwVRZxbxN/cnZfkwimEAXiRHbB7pN
	 qw44yHhRVzdRLaS3e/LX4nW6W//DhZkuILLsb4hvS+VQ2ElGE29/PbXdilLhWi6lWccYC
	 SNzWcoag5y2sSmRuLGFaL85kIhwjfzF0xxYvsCZU1+/zfNlKiIEOmol8vy3Y2NY5R8tGz
	 BQ2cp7rY5V5cDYFWg/H7jpUmRLazKbdKAjhpRhT5uW4H4zTn7nkzKNr21ZUhxt8DPmA6r
	 FlWhf5T2i2PHrOCWbMVqfiNxbYpnvd5ibdSRp2swoicPzE0fQoldNVGufrZ7CuG+Pdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=0D3uvmwfSuLbCyr+bWZTO7wYJbUYkXf32mHdBzjJuGs=;
	b=s1U/64ewF8PWAY578Qs4roxLqqmF5qx85m45fVxfPL1g0LfHEcDessOPVbCJinGs9wKK
	 McbLw9tYWfTt5/j/iIiSgLTjh1Hs4Nv35FhWW4WgoIWnGrri7e35iIR3R9QXbNoo4IR52
	 NEg0LVOPcTZ/9N0r6gTxnMMi4Y0V+LRkYdRlO8tPGy3wFpFmq39TS2/obaupWbnaxXIoe
	 7HRB9iJGzL23ZiI/McIA3u5oOW3GiVu9IRLXmqTiPKhuJ16KazgzEq8mGHX0iJQ/9eETK
	 PLNo4eCAbbKaGnoX9kVjMjAhjyFOyQALDKmdWtDCkKGvawZxeaJQFebnnzJYOCSt0vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oEdbwf6x;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80417606A325
	for <printk@lists.linux.dev>; Wed,  9 Dec 2026 21:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80417606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oEdbwf6x
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so10924537b3.2
        for <printk@lists.linux.dev>; Wed, 09 Dec 2026 13:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796851610; x=1797456410; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0D3uvmwfSuLbCyr+bWZTO7wYJbUYkXf32mHdBzjJuGs=;
        b=oEdbwf6xwpbMr0O6Ds52/QCsfw7C6nQmH2X5XgTLcqaHTdXI7SwIIwXTwt3EoEWGrG
         KVaghiGPbLJanXzyM2Swi/HyxE0JF0fCOvt3UbEGJQprAL2xAvB5StMxiUi8WDSWc7Tc
         ROokL1lxIz4EvDZ/ahvXW4AoIAOfd0XJJnTWY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851610; x=1797456410;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0D3uvmwfSuLbCyr+bWZTO7wYJbUYkXf32mHdBzjJuGs=;
        b=u5dEBKQcY4JibekgNhnuLlQNq8SE3v+BWReMNbtQ2c56LPq1VJa0IkpcRRsDtFDXT6
         J7idE0lntOmVJFv3/LlCMJ35e1kQ+6UoIBFoWauTZdyvzMgR6vszggLemJgaUv8Ohy1P
         wbY0kqMhnlUmsqySi0BbIhdbuf5ft/S5ULTl1nGAUDsOW4t43Wqariuv2fepVQ9q3COH
         AeFn8AKkGsZf2LKLW2/RchEgicQ0Y+AfqV7XV3u6+eDm+f6vEC1n5RO+XZXkQv5cPKRv
         V1WGcvLbLhF1XMj32pN5T/TRBSfE/qC2N1GyG/qGHM8b989ecvB/vbPsLdYavtoEtYqB
         /fBQ==
X-Forwarded-Encrypted: i=1; AL+hErHuRbtun4xazVUJ8cDgHBgzI1hIUUEqIP1YyODcSEo5fNwZKJXWWhHSGZ9lsqBALULhejFVpDk=@lists.linux.dev
X-Gm-Message-State: APuU4Z+L6FSE6dfqf/5frye99HudihhfzeTvp9XB1FTPLRoSK4yUIU+W
	IPsA6GbCO1bmzME16XThrzBndvPXj4zpjl9ahLjNi/HdFGo9ej6J+J1yPboN2tgETAE=
X-Gm-Gg: AZFdTZdJU/CBfZx6mrtm5yETfHPrnaR0kp3oJqddqPH4gUhFIL8Tav/6lO0hzQqDhPh
	DgtpOJZno/aHEZA8B+hiTlGeVlsAZg3upc4Id115Nm6pgyOJ8E+iQ6p3m4j5NqenIlqRqybF5gB
	bmepm5aDZvA2dTVy+K22N/deO8df5MVZrQ6vpPHOYEvVOw82RpGyj+9ZEuAaSeK10fJTnpa6VQJ
	oi7tlfl0Hi5GnmmnRsSuNR4scotyMOyy9Fta0qW+UT/OBFAvnIUrg8T3yc8C5FBKlb7LGq5yoLK
	cGwc1p2D4WqSqKhfCQhQOakIqDOW/nW3lChV3hIpNA1sAk4zr8kdYfLqwUHIzzMk334Bie3lDB3
	ZTBT5InUlnpol5Xrd/xOir0jA2EcZgqeX7UiPOnOlMOrQtzSvvPv/0h8y/fWvGLTI4dbbQCYdqB
	OwourXuVw7NUSsRCQZt5ek21EiHXqyVcubFNvuaYPEilmKXj41txPy3U0togy9rhCK1ebRkM3ff
	6v6NmY08tT6j/3V/ccqUG43b+CsZGkk8RH8zel7FtG+0/IenS1x92xECXSL5tkC1HUOVJzBuvgM
	FrtuFndXu46Z9tR41bj1O2PwlVNb/7ZSsSq6indKDvYIoQApzUmoluqYhN1nq6751sGYlVPL5nH
	U7X5vAsVajyCq7RBSysOIQ+eXJPdnnnN3Pb+gC+NVQezcllv5q80YP8BKC6w1pOTHq8ZVRz0apR
	gVAeoViclqEclq/cTw8YU9DVWmmmhCX/6w3rJcEEMVhDFYrTPVxXV6Cc3IUlrNr5ZsytWPyrmrZ
	0VkhLmyraVULAFsQTc9
X-Received: by 2002:a05:690c:92:b0:8b4:d584:6182 with SMTP id 00721157ae682-8b735b7a6d4mr21740897b3.41.1796851610369;
        Wed, 09 Dec 2026 13:26:50 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366bfbd7sm15472897b3.29.2026.12.09.13.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:26:49 -0800 (PST)
Date: Wed, 09 Dec 2026 16:26:48 -0500
Message-ID: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
To: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    linux-fsdevel@vger.kernel.org,
    Petr Mladek <pmladek@suse.com>,
    John Ogness <john.ogness@linutronix.de>,
    printk@lists.linux.dev,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Since commit c83a20662dd0 ("proc: Add nbcon support for
/proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
console, but the table in proc.rst was never updated. Let's do so.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/filesystems/proc.rst | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index fa7a468e8edf..7286f02369e4 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -1670,8 +1670,8 @@ To see which character device lines are currently used for the system console
 /dev/console, you may simply look into the file /proc/consoles::
 
   > cat /proc/consoles
-  tty0                 -WU (ECp)       4:7
-  ttyS0                -W- (Ep)        4:64
+  ttyS0                -W- (EC N  a)    4:64
+  tty0                 -WU (E   p  )    4:1
 
 The columns are:
 
@@ -1685,6 +1685,7 @@ The columns are:
 | flags              | * E = it is enabled                                   |
 |                    | * C = it is preferred console                         |
 |                    | * B = it is primary boot console                      |
+|                    | * N = it is an nbcon console                          |
 |                    | * p = it is used for printk buffer                    |
 |                    | * b = it is not a TTY but a Braille device            |
 |                    | * a = it is safe to use when cpu is offline           |

base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.56.1

