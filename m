Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.83.114
ARC-Seal: i=4; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798225775;
	b=5DmZIrMadtMXXEDSG4xNFn1o8l37r4Pp2imsNaeVcCeNoShBiEkvrilMDtCMUocoJahP
	 KoBIkKEzAlxWellV6KGmcuadFvFl9dzcmdc2k6Ua5VyS5jAcbtifGBYA1YkHbOgujLWW7
	 D64ImIHXQSJ0OGeUunoQwqHd8LLm5ygfY5SFQl2EUVyOUMDOK8yR2F5XcBaACmIgsUBNC
	 tQ0YrjXUWZuPnR8uiZ64FsoQ9cZvLtmjvu5t1C5cpg+4ieea48ck0DqKXRonmB0DkCXiT
	 pk3RYsSfAvUEjOMCsCNRAAQ/LfiZ/g4xBT9JNAddWVJRN7u3io1yRpBaWILEzNBMihw==
ARC-Message-Signature: i=4; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798225775;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:From:
	 Date:Subject:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-CLOUD-SEC-AV-Info:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-CLOUD-SEC-AV-UUID:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=6WjuRQgHZygOgR5fWMFVBJrVbyMUZMDWTKLt4Y9GUXI=;
	b=NPnFB5lkhEFBtZ/553MECOA7b4WQ0J97Czw/RV5B6ZD9OfbuaGARUsXf4pOzf3Dguysv
	 D7KVZgN9pSf4OGrv/zOuasiVbXlzHbH/UvUl4uriVgog3mkRqt1uoLc2rQHuIijDhgVW5
	 V7YR1VrjhScIB9wir4IKfQeYzgTZSlTZtiY/afSV8wRjYCY+x7hJmG3RBkBkA06zEH5aa
	 +PJfZ8RnrDvmzGckt2Q5ksFBNXJFg6hiQEnLT1R2b42ogoFlAMFxATlz65o9LACesB8fG
	 4rAMOitubLChsbqAblN5Zu7s5govWNYFp9bXooWg51egTuNklF/j6X4noJE0Na/bNuA==
ARC-Authentication-Results: i=4; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solid-run.com;
	spf=pass smtp.mailfrom=solid-run.com;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=M6x9RoZ0;
	dkim=pass header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=M6x9RoZ0;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.83.114
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023114.outbound.protection.outlook.com [52.101.83.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F58606A31A
	for <printk@lists.linux.dev>; Fri, 25 Dec 2026 19:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F58606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solid-run.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=M6x9RoZ0;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=M6x9RoZ0
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=KfEkEQiIMCj9qF/s5hr2oJxmM8sGWPL0OQQ5uXroCNMe/i9BEqD9SuT5gbjno1n7r81E7/Sl9kn5jIZvlzDWTOno4kYGKZRId8ah4brx4Z3kN9NkYY7WBsm5MVqHnOwvNLu1Dfs6UmCPVqQpnecq9KCSItUDdACYbKCWgd+W0lpvKm+BmP4et/9DSg6KfyCHnfwP5Et3cPMudD18M8TtmMNSwkW9l5V9ixFUSPqX9bry+f+IOx7QMjIxTUT/d1o9CEQpUaXHiKtvXtJ5WvUrpeiYFaFiGgtuO76DciJGZY4wOMlnustqiUsURz6tzCQ1XKT6MJP+WtgJYIOurC5LRw==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6WjuRQgHZygOgR5fWMFVBJrVbyMUZMDWTKLt4Y9GUXI=;
 b=gI0PkbWoiXzoMXhDd+el8gQ1WcVYDZHlCf4ilV2QwBhUfLhTavBgL+qnuaHO/TmQOzRS7WZlDegsTAwzdnliwltWxBmSHo8JhdXHUsadU3p+avkAx63XfxzDbUXzRtshhI5Am+AMNZpv64kCgYSKkM8QycW2nUSWymTx9+caVYOjJDkG1PD1yNBiqA0WGX4gs45HBBZ+TtkVYDJstTIRJlK1aOqm8ajKcAplNmZL3SG89ixbF4o17pJ5AbDCKm8grVwjdx5AkUQ5zXH2ZwyCl0EftkVyNlV4CpDIK1m9tu5PHBBISyXVaX1+0ew8MU97BIplEhk1L5Lbmghqnj9FMw==
ARC-Authentication-Results: i=3; mx.microsoft.com 1; spf=fail (sender ip is
 52.17.62.50) smtp.rcpttodomain=amazon.com smtp.mailfrom=solid-run.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=solid-run.com; dkim=pass (signature was verified)
 header.d=solid-run.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=solid-run.com] dkim=[1,1,header.d=solid-run.com]
 dmarc=[1,1,header.from=solid-run.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6WjuRQgHZygOgR5fWMFVBJrVbyMUZMDWTKLt4Y9GUXI=;
 b=M6x9RoZ0dPgblYd6l4E0NkUoeKaOy2DIkKs9EpQNJ86GsBkVqkvzPdxQN0WMKGbRQUx6g/UbJqr8o+Pt84GpeumjhrgLoW7YSlauTlw4sHQdMaq5GdIqNBFKLfhonEtQ/qKhH+icwbt6ZyB16g7TXQgHDU3u3pDPV0dA4mGnhedtYhwJnW8TM+ALNaILwlymYF3GFmfUpKh/5VSNYAfJYsGABQk+Z9k/0rMGdbOO+pWs6EEZmTuV/znzDVH2IHXtwK5QuFjh7xnkLKieldaUQ8Nm7MHRCq68kKR0K9sTfbD1ierITM7k6MZVHt8ncDCT4QtSRy6g+y5h40Xt4WBPNA==
Received: from AM6PR10CA0047.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:209:8c::25)
 by BR2PR04MB158726.eurprd04.prod.outlook.com (2603:10a6:2c8:5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 19:09:29 +0000
Received: from AMS1EPF0000009B.eurprd02.prod.outlook.com
 (2603:10a6:209:8c:cafe::8b) by AM6PR10CA0047.outlook.office365.com
 (2603:10a6:209:8c::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Fri,
 25 Dec 2026 19:09:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 AMS1EPF0000009B.mail.protection.outlook.com (10.167.242.72) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.6
 via Frontend Transport; Fri, 25 Dec 2026 19:09:29 +0000
Received: from emails-9809376-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-197.eu-west-1.compute.internal [10.20.6.197])
	by mta-outgoing-dlp-911-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 1A9A77EF92;
	Fri, 25 Dec 2026 19:09:29 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1798225769;
 b=aDqVtRv8LDcyYXWLhcV6KXt16RS4AJMR9Q/uyNmtHtwZUQzL4W1VsiPi/+JcdtE7qch99
 Id7y4MRpS4g83oMmWNkxOuOtQ6xkhTOw0CJkf4+FrAx3XJmW/cj0y3TC7cG6HDoiTOgYp+m
 dnyBwyXU0dHzSZqSvAOVGcHG4KODyBM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1798225769; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=6WjuRQgHZygOgR5fWMFVBJrVbyMUZMDWTKLt4Y9GUXI=;
 b=WvpuYbumrUh0JAcrrTdW4CD33gcCVaLEYAkw5SvSdjCAxDe8DNVyADf8TvKYi+AdI2N6F
 NLvQEC8r+kqSNyNrjS3eLs0HAOVoBSXTeKu/sQbi6MZ8jtCOq/eB6YWiXsiqHCLo17QO0Uy
 EgiXSFvba5oRqqrolX6Zsm5gbY97HH0=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6WjuRQgHZygOgR5fWMFVBJrVbyMUZMDWTKLt4Y9GUXI=;
 b=M6x9RoZ0dPgblYd6l4E0NkUoeKaOy2DIkKs9EpQNJ86GsBkVqkvzPdxQN0WMKGbRQUx6g/UbJqr8o+Pt84GpeumjhrgLoW7YSlauTlw4sHQdMaq5GdIqNBFKLfhonEtQ/qKhH+icwbt6ZyB16g7TXQgHDU3u3pDPV0dA4mGnhedtYhwJnW8TM+ALNaILwlymYF3GFmfUpKh/5VSNYAfJYsGABQk+Z9k/0rMGdbOO+pWs6EEZmTuV/znzDVH2IHXtwK5QuFjh7xnkLKieldaUQ8Nm7MHRCq68kKR0K9sTfbD1ierITM7k6MZVHt8ncDCT4QtSRy6g+y5h40Xt4WBPNA==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by PA4PR04MB7871.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 25 Dec
 2026 19:09:19 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%4]) with mapi id 15.21.0755.011; Fri, 25 Dec 2026
 19:09:19 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Fri, 25 Dec 2026 20:09:12 +0100
Subject: [PATCH RFC] printk: nbcon: Do not write the device context while
 the console is owned
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-nbcon-device-ctxt-write-v1-1-557e404b65f5@solid-run.com>
X-B4-Tracking: v=1; b=H4sIAFe/LmsC/x2MMQqAMAwAvyKZDdiCUVwFH+AqDlqjZqnSFi2If
 7c4HtzdA56dsIcme8DxJV4Om0DlGZh9shujLIlBF5qU1iXa2RwWl6QaRhNiwNtJYKS6WokUqbm
 oINWn41Xifx6g71oY3/cD/Zc5LG4AAAA=
X-Change-ID: 20261225-nbcon-device-ctxt-write-687f66161b07
To: Petr Mladek <pmladek@suse.com>, John Ogness <john.ogness@linutronix.de>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Eliav Farber <farbere@amazon.com>, printk@lists.linux.dev, 
 Josua Mayer <josua@solid-run.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: FR2P281CA0052.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:93::15) To MMZPR04MB400504.eurprd04.prod.outlook.com
 (2603:10a6:190:28::8)
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	MMZPR04MB400504:EE_|PA4PR04MB7871:EE_|AMS1EPF0000009B:EE_|BR2PR04MB158726:EE_
client-request-id: 1fce7475-d901-4d7c-9f1f-f95f8a88b984
request-id: 4db33059-8bec-41a3-abcf-08df62ba93f9
X-MS-Office365-Filtering-Correlation-Id: 09d41e71-c249-4e6b-7d67-08df62ba99d9
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|23010399003|376014|366016|261223233116899003|52116014|10070799003|1800799024|18002099003|10067099003|261028144727099003|261022113327099003|261021135927099003|261009223027099003|261022105027099003|261102123227099003|261102125427099003|261026140227099003|261021121427099003|261026121527099003|261022075727099003|6133799003|56012099006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info-Original:
 LjMeXkjF9fdPpWEFXGw6E0Lomh/hXnrAYmcsWgAmAzagq1/RQgWalyqmexPjpMw6SL8vBAJFlC+nEv5wOeHTF0EFvlCi1Q1dYNg73BZe53i1wVdO6Y7o3TWTXWaLR352B0bXx3Ah8/XIeaE/xxnHNwxG6SyK/iQfF65lINfS3T9WBkmykfvhFPl/wkAY4qJD8nQtd7WPy9hwCXacYQ6fXB5yHsxVOWBil2f4ATzUAEDL9WBcy12fN3ljDSKNY6pyfU7SAHuvEv6TAGy6rLrZCzmubcglQcu63NrcEw3oC3yrI8DoPm6Sq6x12Y/gPfn7TeFW+SrPYU8EQ7VU26w2+uBNI1DH4lSzPjSaY2QV+aPZkv5whC/tUTw0zRGRolWGCgZWJ9WQGFvnPjsfeXF3CWjVIQlIRZF38q0ydmTBL4miDv0w3Se2XGoidpSEvG6YJwfgbT6TTJGcGsnzQXRC3n14UIWsSCceEYelCEBqhRXPdQMw82MbtVsUhnb2Nif6J6yv9DMk32Lco1E6DRyj7YCbE4ELzP1L0mRd2mJYGsSqwAi0XkO8k4NmI2Q3xEAnjhdxtSRsNXuXp+OOObsEZEfGgKpn4f8gRkoFYEo7N0EGDYMX9JM6JJZkPO5QQhBYuqoL3QjuvYwEvVNTvBofaonIbPd8C2N/jnsUaPzHV9c=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(261223233116899003)(52116014)(10070799003)(1800799024)(18002099003)(10067099003)(261028144727099003)(261022113327099003)(261021135927099003)(261009223027099003)(261022105027099003)(261102123227099003)(261102125427099003)(261026140227099003)(261021121427099003)(261026121527099003)(261022075727099003)(6133799003)(56012099006)(5023799004)(3023799007);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 QR1S6qowhOhnx9pOrOGIkeLsvgPFXBRFcBGUsRPBiyz75qy00tJfgZGUszyRz4VpU5Xkl+7r27Xfj8BCsXZS1O8aUKOBeZDBrBU7PKrC3o6fNGD96suejQncdnW146MOSq+vSJFLBWl32hfOZaQIjBBNCll5uHGjdVSbeFj/MYwgtD0jxiWifjcJDw+Wsm6X2g3CoVRHZyhoBi63d2KnB9iFJ2elX3UAYAnUSd2gO9cJvhNp204Jag/ZOSUdlAH5gzofurkFg4IfFhHi8yikIpRHTNb90IdK19NdCF77kmo6bbVifCjOgWMjvCderHUqRQFV2swzopOmW2YDITcZoQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7871
X-CLOUD-SEC-AV-UUID: 4c4f26b2b82742e8a20da052df3023ba:solidrun,office365_emails,sent,inline:5448f4dc5364c309de9994c28fecff5e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P/OyIUURasd0YgtoCI9euCfD0Jr0cLusKQa78KeY4e+q34AjymGOzFwpfNFdzWeFvkmRHqMrHJeFcXkWuyMEvKgYRr24XJ4zA7kDx5vfYx4KZpsujROpfh7w0obhkVatmg61z4HYvYLVjX8lgwiTTM4M1nCJg3rHyUjdU2568XJ8azRH6iWBKvMiFCj5/pZmpwEQlPaLpbtOfKB0v+3n/61RdVdxL5pOR54sG0SQyFAqNF34ymlY0pWyVpiDVLH4yrexeMsROu5bYESdSthRe/USGO6wypUweaWXhYAs5lSIrBI2Qvme3iqZa/ZJXxDiHPuqz6muWDDKxIRzRSzF2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6WjuRQgHZygOgR5fWMFVBJrVbyMUZMDWTKLt4Y9GUXI=;
 b=W9f5VXHWP/KCiBkE8UUozPFbR68nY4kobj17cSbfxdUtRKbzmeFT3nuUbtDARz7qh39Vu0zpK68SL5Z89M3ip4h9UAymbHMJAVDsys7VWj9/R7kPq05/pYOrf/kpHgJOeIpUFl6w7IrX2a9nUANIOqGoYT2R3owdi3nge7Su/7UAOmUGo17VlHRTie884zA96Z7Od7qAbj4hRuNAYjneOrlELwI7nxK3801Tsvo99qwClbzzHd68QQFwi5gh7YM4XgW0eEbfxEu+4GQnnWQ2LoQLXiOca1YEY+r5xfApTzLBf1aAudIelkEsEafLNW59RbfT9OLeEgdb7/oOVzmdKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AMS1EPF0000009B.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	4db33059-8bec-41a3-abcf-08df62ba93f9
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|14060799003|36860700016|376014|261223233116899003|23010399003|82310400026|35042699022|1800799024|18002099003|10067099003|261021121427099003|261021135927099003|261026121527099003|261026140227099003|261022113327099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261102125427099003|261102123227099003|6133799003|5023799004|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	J8DL92D7CY6lyuiv9hcaDB8rbyFEHhzpXTdzzLxvA57odKwTM19RST5s0kSQ/HztVjTgY8d2WfpWde4tkuGBDh7ZC51XJ5aK5FuxaKV+3dE4sj0xibCa1c6JthOlHV3Obc1rEf7Gyml5mhf9siPztcwd1TnGP+zY3om2LpMRYfOYn+l6kmGVUPji1aPMpqYa6wDLJGcLH0Awhp66/4JR+5tQCAbf0PBl2r6L+9XueUi5Fr5qpU5NrJe0XOllHJKy33ue0qXuqAehrRSkx90ccOMHhnXWGC8LmCLzMapoLGtp9+dn6OFJJdueP/CSl4qHXma3q7AN2gLzV5JDZe8RsW47nFv275LISs6GEl35sAhWvjBNrZ6L2LcdYWJCPP4sxU9H+AxLQ/AX8/RT8cgHt7HZuZnSw2K6r6tDTI4CLTz/Nh9/KJ81GbPmNVEZTqjaWL0JQbJpFxD2ph0V5xK4FeTMD+eCE31Gzj/KEBa2QhrZEcj2XmPGMvTuJL31WBOj4DMF4EvbN3sE3S3k8Mx05hSKdIjE4cfCyX5jXogeA31FAKRHif66jd2pONZkHDN09y5ZTBTqbo0zIf3XBMnXc4GRaOdMi7C/VXNbt2swVlL7rd/HToV3ldP8ndBXQs9f5x0wnzo3KZXe2PEfSv8p1NXlL9iuq1bmhWNQukxxZeqRliri45su5QpxE8GuClcuE9kZjThsztYKxgKAKmJtCg==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(14060799003)(36860700016)(376014)(261223233116899003)(23010399003)(82310400026)(35042699022)(1800799024)(18002099003)(10067099003)(261021121427099003)(261021135927099003)(261026121527099003)(261026140227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102125427099003)(261102123227099003)(6133799003)(5023799004)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZuRX3gm4sUlMlHZI78oT5MHuLkydclPVkbGrZT7KVy0DOmo6Ebo/EGf2Bz+p2uAz9NhGcc7lV4V6oq7aBwRfIcdwGIbFfxxENyUwz0tuGek6tgl7y75dOuW/EXMzwITf0iBHCITMQAJr0kJLO6QG45npyB3xWuSle+Y4yd+X69mq1cImTptls2plhJNOM/D4CANXFpof21Dqjll04m8/WZCdRjR+nsxhfcIEqH0/X+0OtqHoskneQ0VftV/e/hkFWbx/yzgMguIxLBZpK7WO/HbC3k5QCA9kby7giNUiU1VFUJb/vdgXID5S2TA6/Ia3eJoSqR0ziSs5xbsluBXG7hboyonY61J0+0WscwaYm2AM0bMpe7IXPUeo+SqjF7ptuYb/1CwZTUhRgEi6pe80iSrBWNqf4BMvaoYe73EHsN+QpFxrMomHrCO+aB6wsVQt
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 19:09:29.3615
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 09d41e71-c249-4e6b-7d67-08df62ba99d9
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF0000009B.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2PR04MB158726

uart_port_lock() calls nbcon_device_try_acquire() in a loop until it owns
the console. Whether an attempt can succeed depends only on the ownership
state, and the context in con->nbcon_device_ctxt is used only when it
can. Yet each attempt starts by clearing that context, so a CPU waiting
for an owned console keeps storing to shared memory for nothing.

On arm64 the context shares a cache line with con->nbcon_state (offsets
176 and 160 of struct console), so these stores hit the line that the
owner needs for its atomic updates of the ownership state.

On v7.4-rc7 this made console output crawl and ended in hard lockups on
LX2160A (16x Cortex-A72, no LSE atomics, PL011 at 921600 baud) booted
with keep_bootcon. In that setup printk callers emit records with
write_atomic() without taking the port lock, while systemd opens and
closes the console tty and spins in uart_port_lock().

Instrumenting pl011_console_write_atomic() showed a write of 184
characters taking 973 ms, of which all 186 waits for the UART added up
to 2 ms. The write completed 1 us after the waiting CPU left the loop
to print a debug message. The remaining work in that function is
nbcon_enter_unsafe() and nbcon_exit_unsafe(), so the time is assumed to
be lost in their retry loops around nbcon_state_try_cmpxchg(). Without
LSE atomics that compare-and-exchange is an LL/SC sequence, which fails
whenever another CPU writes to the cache line in between.

Read the ownership state first and write the context only when the
acquire can succeed. Return early when the console is owned or
requested, which are the cases in which nbcon_context_try_acquire()
fails for a context of NBCON_PRIO_NORMAL, so the outcome of an attempt
does not change.

With this change alone the slow writes were gone, with the loop in
uart_port_lock() unchanged.

Commit 41d49668ac99 ("serial: core: Don't spin for nbcon ownership with
the port lock held") fixes a different problem in the same loop, the
endless spin during a panic on another CPU, by dropping the port lock
between attempts. It still writes the context on every attempt, but at a
lower rate, and with it alone the slow writes did not show either.

The analysis and this change were made with the help of an AI coding
assistant.

Fixes: adf6f37d142e ("nbcon: Add API to acquire context for non-printing operations")
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
RFC because the problem no longer reproduces since commit 41d49668ac99
landed: 12 of 12 boots were clean with that commit and without this
patch, on a kernel with lockdep enabled, compared to 3 of 3 boots with
slow writes before. The attempts still write next to the ownership
state, and I expect the margin to be smaller without lock debugging,
which I have not tested.

Based on v7.4, which does not contain commit 41d49668ac99 yet; the
patch applies unchanged on top of it.
---
 kernel/printk/nbcon.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
index 5f8afaca88665..4e35f125aee55 100644
--- a/kernel/printk/nbcon.c
+++ b/kernel/printk/nbcon.c
@@ -1882,9 +1882,19 @@ void nbcon_free(struct console *con)
 bool nbcon_device_try_acquire(struct console *con)
 {
 	struct nbcon_context *ctxt = &ACCESS_PRIVATE(con, nbcon_device_ctxt);
+	struct nbcon_state cur;
 
 	cant_migrate();
 
+	/*
+	 * Callers retry in a loop. Do not write to the cache line of the
+	 * ownership state while the console is owned, that can starve the
+	 * atomic state updates of the owner.
+	 */
+	nbcon_state_read(con, &cur);
+	if (cur.prio != NBCON_PRIO_NONE || cur.req_prio != NBCON_PRIO_NONE)
+		return false;
+
 	memset(ctxt, 0, sizeof(*ctxt));
 	ctxt->console	= con;
 	/* Keep in sync with nbcon_braille_try_acquire(). */

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261225-nbcon-device-ctxt-write-687f66161b07

Best regards,
-- 
Josua Mayer <josua@solid-run.com>

