"use client";
import { useEffect, useState } from "react";

export default function Home() {
  const [messages, setMessages] = useState([]);
  const [index, setIndex] = useState(0);

  useEffect(() => {
    fetch("/data/messages.json")
      .then(res => res.json())
      .then(data => setMessages(data));
  }, []);

  useEffect(() => {
    const timer = setInterval(() => {
      setIndex(prev => (messages.length ? (prev + 1) % messages.length : 0));
    }, 5000);
    return () => clearInterval(timer);
  }, [messages]);

  if (!messages.length)
    return (
      <div style={{ fontSize: "30px", textAlign: "center", marginTop: "20vh" }}>
        טוען פירגונים...
      </div>
    );

  const msg = messages[index];

  return (
    <div
      style={{
        height: "100vh",
        display: "flex",
        alignItems: "center",
        justifyContent: "center",
        flexDirection: "column",
        fontSize: "40px",
        textAlign: "center",
        background: "#f0f0f0"
      }}
    >
      <h1>🎉 לוח הפירגונים 🎉</h1>
      <div
        style={{
          marginTop: 40,
          padding: 40,
          borderRadius: 20,
          background: "#fff",
          boxShadow: "0 0 10px rgba(0,0,0,0.2)"
        }}
      >
        <p>{msg.text}</p>
        <strong>— {msg.name}</strong>
      </div>
    </div>
  );
}
