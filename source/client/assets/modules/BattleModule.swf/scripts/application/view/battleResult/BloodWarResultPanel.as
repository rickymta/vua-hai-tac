package application.view.battleResult
{
   import flash.utils.Dictionary;
   import flashx.textLayout.formats.TextAlign;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class BloodWarResultPanel extends BattleResultPanel
   {
      
      private var starsInfo:Label;
      
      private var nextInfo:Label;
      
      private var overViewInfo:Label;
      
      private var bg1:UISkin;
      
      public function BloodWarResultPanel()
      {
         super();
         labelOfExp.text = Globalization.getString("battle.bloodwar.4");
         addChild(this.overViewInfo = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.overViewInfo.x = 270;
         this.overViewInfo.y = 80;
         this.overViewInfo.autoSize = TextAlign.CENTER;
         addChild(this.starsInfo = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.starsInfo.x = 210;
         this.starsInfo.y = 110;
         addChild(this.nextInfo = new Label("",TextFormatLib.format_0xFF0000_12px_s));
         this.nextInfo.x = 160;
         this.nextInfo.y = 150;
      }
      
      public function formatInfo(param1:int, param2:int, param3:int, param4:int, param5:String) : void
      {
         var starDic:Dictionary = null;
         var conf:XML = null;
         var judgeStars:Dictionary = null;
         var xml:XML = null;
         var pXml:XML = null;
         var diffcult:int = 0;
         var evaluate:int = 0;
         var extra:int = 0;
         var overViewb:String = null;
         var nextAllocaLevel:int = 0;
         var nextRewardLevel:int = 0;
         var arr1:Array = null;
         var cur:* = undefined;
         var arr2:Array = null;
         var level:int = param1;
         var armyId:int = param2;
         var hardlv:int = param3;
         var star:int = param4;
         var appraisal:String = param5;
         starDic = new Dictionary();
         judgeStars = new Dictionary();
         for each(xml in XmlManager.blood.blood)
         {
            arr1 = xml.@levelStars.toString().split(",");
            for each(cur in arr1)
            {
               arr2 = cur.split("|");
               starDic[int(arr2[0])] = int(arr2[1]);
            }
            arr1 = xml.@judgeStars.toString().split(",");
            for each(cur in arr1)
            {
               arr2 = cur.split("|");
               judgeStars[String(arr2[0])] = int(arr2[1]);
            }
            conf = xml;
         }
         pXml = XmlManager.blood_ponits.blood_ponits.(@id == level)[0];
         diffcult = int(starDic[hardlv]);
         evaluate = int(judgeStars[appraisal]);
         extra = String(pXml.@addStars) == "" ? 0 : int(pXml.@addStars);
         overViewb = extra == 0 ? "" : StringUtil.substitute(Globalization.getString("battle.bloodwar.2"),extra);
         this.overViewInfo.htmlText = StringUtil.substitute(Globalization.getString("battle.bloodwar.1"),diffcult,evaluate,overViewb);
         this.starsInfo.htmlText = StringUtil.substitute(Globalization.getString("battle.bloodwar.3"),star);
         nextAllocaLevel = this.findNextAllocaLevel(level);
         nextRewardLevel = this.findNextRewardLevel(level);
         if(nextAllocaLevel != -1)
         {
            this.nextInfo.text = String(pXml.@properties) == "" ? StringUtil.substitute(Globalization.getString("bloodwar.38"),nextAllocaLevel - level) : StringUtil.substitute(Globalization.getString("bloodwar.38b"));
         }
         if(nextRewardLevel != -1)
         {
            if(this.nextInfo.text != "")
            {
               this.nextInfo.text += "   ";
            }
            this.nextInfo.text += String(pXml.@addStars) == "" ? StringUtil.substitute(Globalization.getString("bloodwar.39"),nextRewardLevel - level) : StringUtil.substitute(Globalization.getString("bloodwar.39b"));
         }
      }
      
      public function findNextAllocaLevel(param1:int) : int
      {
         var xmlList:XMLList = null;
         var cur:XML = null;
         var level:int = param1;
         xmlList = XmlManager.blood_ponits.blood_ponits.(@id > level);
         for each(cur in xmlList)
         {
            if(String(cur.@properties) != "")
            {
               return int(cur.@id);
            }
         }
         return -1;
      }
      
      public function findNextRewardLevel(param1:int) : int
      {
         var xmlList:XMLList = null;
         var cur:XML = null;
         var level:int = param1;
         xmlList = XmlManager.blood_ponits.blood_ponits.(@id > level);
         for each(cur in xmlList)
         {
            if(String(cur.@addStars) != "")
            {
               return int(cur.@id);
            }
         }
         return -1;
      }
   }
}

