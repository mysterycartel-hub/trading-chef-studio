import React from "react";
import type { ChefPose } from "../types/sceneTypes";

type Props = {
  pose?: ChefPose;
  size?: number;
  x?: number;
  y?: number;
};

/**
 * ChefAvatar renders a placeholder badge when avatar PNGs are missing.
 * To enable real images, drop chef-confident.png etc. into public/chef/
 * and switch the inner content to use Remotion's <Img> component.
 */
export const ChefAvatar: React.FC<Props> = ({
  pose = "confident",
  size = 220,
  x = 70,
  y = 390,
}) => {
  return (
    <div
      style={{
        position: "absolute",
        left: x,
        top: y,
        width: size,
        height: size,
        borderRadius: "50%",
        background: "linear-gradient(135deg, #ffcc4d, #ff7a00)",
        border: "7px solid white",
        boxShadow: "0 18px 42px rgba(0,0,0,0.4)",
        overflow: "hidden",
        display: "flex",
        alignItems: "center",
        justifyContent: "center",
        fontFamily: "Arial",
        fontWeight: 900,
        textAlign: "center",
        color: "#111",
        fontSize: size * 0.12,
      }}
    >
      <div>👨‍🍳<br />{pose.toUpperCase()}</div>
    </div>
  );
};
