package worldboat.view
{
   import flash.display.MovieClip;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class BoatChangeComp extends UISprite
   {
      
      public var curBoatId:int;
      
      private var boatMC:MovieClip;
      
      public var fightIcon:UISkin;
      
      private var boatNameLb:Label;
      
      public function BoatChangeComp(param1:int, param2:Array, param3:Array, param4:Boolean = false, param5:String = "", param6:int = 0)
      {
         var comBg:UISkin;
         var indexid:int;
         var xStr:String = null;
         var yStr:String = null;
         var xArr:Array = null;
         var yArr:Array = null;
         var lvl:int = 0;
         var boatId:int = param1;
         var nameArr:Array = param2;
         var lvlArr:Array = param3;
         var isMonster:Boolean = param4;
         var monsterName:String = param5;
         var assID:int = param6;
         super();
         comBg = null;
         if(isMonster)
         {
            comBg = UIManager.getUISkin("monsterStrengthModelBg");
         }
         else
         {
            comBg = UIManager.getUISkin("worldBoatchangeCompBg");
         }
         addChild(comBg);
         if(boatId == 0)
         {
            boatId = 1;
         }
         if(isMonster)
         {
            this.boatMC = AssetManager.getMc("nepModel_" + assID);
         }
         else
         {
            this.boatMC = AssetManager.getMc("crossservershipfightmodule.Front_" + boatId);
         }
         this.boatMC.x = 80;
         this.boatMC.y = 125;
         addChild(this.boatMC);
         if(isMonster)
         {
            xStr = XmlManager.worldNeptune.children().(@ID == boatId).attribute("neppositionX");
            yStr = XmlManager.worldNeptune.children().(@ID == boatId).attribute("neppositionY");
            xArr = xStr.split("|");
            yArr = yStr.split("|");
            if(xArr[0] == Globalization.getString("MonsterStrength.13"))
            {
               this.boatMC.x += xArr[1];
            }
            else if(xArr[0] == Globalization.getString("MonsterStrength.14"))
            {
               this.boatMC.x -= xArr[1];
            }
            if(yArr[0] == Globalization.getString("MonsterStrength.13"))
            {
               this.boatMC.y += int(yArr[1]);
            }
            else if(yArr[0] == Globalization.getString("MonsterStrength.14"))
            {
               this.boatMC.y -= int(yArr[1]);
            }
         }
         this.fightIcon = UIManager.getUISkin("worldBoatFightIcon");
         this.fightIcon.x = 5;
         this.fightIcon.y = 5;
         addChild(this.fightIcon);
         this.boatNameLb = new Label("",TextFormatLib.format_0xffcc00_12px);
         indexid = boatId - 1;
         if(isMonster)
         {
            lvl = int(XmlManager.worldNeptune.children().(@ID == boatId).attribute("condition"));
            this.boatNameLb.x = 80;
            this.boatNameLb.text = "Lv." + lvl + " " + monsterName;
         }
         else
         {
            this.boatNameLb.x = 40;
            this.boatNameLb.text = "Lv." + lvlArr[indexid] + " " + nameArr[indexid];
         }
         if(isMonster)
         {
            this.boatNameLb.y = 170;
         }
         else
         {
            this.boatNameLb.y = 140;
         }
         addChild(this.boatNameLb);
      }
   }
}

