package halloffame.util
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.equipList.HeroStandAnimationWithToolTip;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.color.ColorLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class HallOfFameOne extends UISprite
   {
      
      private var userRankLb:Label;
      
      private var unameLb:Label;
      
      private var serverNameLb:Label;
      
      private var userLvLb:Label;
      
      private var userFightForceLb:Label;
      
      private var userDegreeNum:Label;
      
      public var userStandModel:HeroStandAnimationWithToolTip;
      
      private var lookFormationDetailBtn:Button;
      
      private var modelStandBg:UISkin;
      
      private var diBg:UISkin;
      
      private var mingBg:UISkin;
      
      public var curUserObj:Object;
      
      public var medalLb:Label;
      
      public var lvNumLb:Label;
      
      public var fightNumLb:Label;
      
      public var degNumLb:Label;
      
      public var medalNumLb:Label;
      
      public var serverNumLb:Label;
      
      public function HallOfFameOne()
      {
         super();
         this.userRankLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.diBg = UIManager.getUISkin("hallOfFameDi");
         this.diBg.y = -10;
         addChild(this.diBg);
         this.mingBg = UIManager.getUISkin("hallOfFameMing");
         this.mingBg.y = this.diBg.y;
         this.mingBg.x = this.diBg.x + 55;
         addChild(this.mingBg);
         this.unameLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.unameLb.y = this.userRankLb.y + 26;
         addChild(this.unameLb);
         this.serverNameLb = new Label(Globalization.getString("peakKingFight.36"),TextFormatLib.format_0x00FF00_12px);
         this.serverNameLb.y = this.unameLb.y + 20;
         addChild(this.serverNameLb);
         this.serverNumLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.serverNumLb.x = this.serverNameLb.x + 70;
         this.serverNumLb.y = this.serverNameLb.y;
         addChild(this.serverNumLb);
         this.userLvLb = new Label(Globalization.getString("peakKingFight.37"),TextFormatLib.format_0x00FF00_12px);
         this.userLvLb.y = this.serverNameLb.y + 20;
         addChild(this.userLvLb);
         this.lvNumLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.lvNumLb.x = this.userLvLb.x + 70;
         this.lvNumLb.y = this.userLvLb.y;
         addChild(this.lvNumLb);
         this.userFightForceLb = new Label(Globalization.getString("peakKingFight.38"),TextFormatLib.format_0x00FF00_12px);
         this.userFightForceLb.y = this.userLvLb.y + 20;
         addChild(this.userFightForceLb);
         this.fightNumLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.fightNumLb.x = this.lvNumLb.x;
         this.fightNumLb.y = this.userFightForceLb.y;
         addChild(this.fightNumLb);
         this.userDegreeNum = new Label(Globalization.getString("peakKingFight.39"),TextFormatLib.format_0x00FF00_12px);
         this.userDegreeNum.y = this.userFightForceLb.y + 20;
         addChild(this.userDegreeNum);
         this.degNumLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.degNumLb.x = this.lvNumLb.x;
         this.degNumLb.y = this.userDegreeNum.y;
         addChild(this.degNumLb);
         this.medalLb = new Label(Globalization.getString("peakKingFight.40"),TextFormatLib.format_0x00FF00_12px);
         this.medalLb.y = this.userDegreeNum.y + 20;
         addChild(this.medalLb);
         this.medalNumLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.medalNumLb.x = this.lvNumLb.x;
         this.medalNumLb.y = this.medalLb.y;
         addChild(this.medalNumLb);
         this.userStandModel = new HeroStandAnimationWithToolTip();
         this.userStandModel.y = this.userDegreeNum.y + 35;
         this.modelStandBg = UIManager.getUISkin("standModelBg");
         this.modelStandBg.x = -25;
         this.modelStandBg.y = this.userDegreeNum.y + 215;
         this.lookFormationDetailBtn = new Button(Globalization.getString("peeknessFight.13"),TextFormatLib.format_0xffed89_12px);
         this.lookFormationDetailBtn.x = 0;
         this.lookFormationDetailBtn.y = this.userDegreeNum.y + 285;
         addChild(this.lookFormationDetailBtn);
         this.lookFormationDetailBtn.addEventListener(MouseEvent.CLICK,this.lookFormationHandler);
      }
      
      public function setData(param1:Object) : void
      {
         var str:String;
         var numArr:Array;
         var curRank:int;
         var txtColor:uint;
         var dressId:String;
         var modelNameStr:String;
         var num1Bg:UISkin = null;
         var num2Bg:UISkin = null;
         var numBg:UISkin = null;
         var num3Bg:UISkin = null;
         var modleArr:Array = null;
         var modelName:String = null;
         var userObj:Object = param1;
         this.curUserObj = userObj;
         str = userObj.rank;
         numArr = str.split("");
         if(numArr.length == 1)
         {
            this.mingBg.x = this.diBg.x + 55;
            numBg = UIManager.getUISkin("hallOfFameRank" + numArr[0]);
            numBg.x = this.diBg.x + 29;
            numBg.y = -10;
            addChild(numBg);
         }
         else if(numArr.length == 2)
         {
            this.mingBg.x = this.diBg.x + 60;
            num1Bg = UIManager.getUISkin("hallOfFameRank" + numArr[0]);
            num2Bg = UIManager.getUISkin("hallOfFameRank" + numArr[1]);
            num1Bg.x = this.diBg.x + 25;
            num2Bg.x = this.diBg.x + 38;
            addChild(num1Bg);
            addChild(num2Bg);
            num2Bg.y = num1Bg.y = -10;
         }
         else if(numArr.length >= 3)
         {
            this.mingBg.x = this.diBg.x + 70;
            num1Bg = UIManager.getUISkin("hallOfFameRank" + numArr[0]);
            num2Bg = UIManager.getUISkin("hallOfFameRank" + numArr[1]);
            num3Bg = UIManager.getUISkin("hallOfFameRank" + numArr[2]);
            num1Bg.x = this.diBg.x + 25;
            num2Bg.x = this.diBg.x + 37;
            num3Bg.x = this.diBg.x + 48;
            addChild(num1Bg);
            addChild(num2Bg);
            addChild(num3Bg);
            num3Bg.y = num2Bg.y = num1Bg.y = -10;
         }
         this.fightNumLb.text = "" + userObj.fight_force;
         this.unameLb.text = userObj.uname;
         this.serverNumLb.text = userObj.servername;
         curRank = int(userObj.rank);
         txtColor = uint(ColorLib.deepOrange);
         if(curRank == 1)
         {
            txtColor = 16735751;
            this.modelStandBg = UIManager.getUISkin("standModelBgFirst");
            this.modelStandBg.x = -32;
            this.modelStandBg.y = 315;
         }
         else if(curRank == 2)
         {
            txtColor = 14558122;
         }
         else if(curRank == 3)
         {
            txtColor = uint(ColorLib.cyanBlue);
         }
         else
         {
            txtColor = uint(ColorLib.deepOrange);
         }
         this.unameLb.textColor = txtColor;
         this.degNumLb.text = "" + userObj.total_popular_num;
         this.lvNumLb.text = "" + userObj.level;
         this.medalNumLb.text = "" + userObj.medal_num;
         dressId = userObj.dressid;
         modelNameStr = "";
         if(int(dressId) != 2100011)
         {
            modelNameStr = XmlManager.itemsConf.children().item.(@id == dressId).attribute("canDressHero");
         }
         if(modelNameStr == "")
         {
            this.userStandModel.refresh(userObj.htid);
         }
         else
         {
            modleArr = modelNameStr.split("|");
            modelName = "";
            modelName = modleArr[1];
            this.userStandModel.refreshWithSWFName(modelName,userObj.htid);
         }
         CustomToolTipManager.instance.remove(this.userStandModel);
         addChild(this.modelStandBg);
         addChild(this.userStandModel);
      }
      
      private function lookFormationHandler(param1:MouseEvent) : void
      {
         var _loc2_:Object = param1.currentTarget.parent.curUserObj;
         AppFacade.instance.sendNotification(NoticeConst.CS_HALLOFFAME_DETAILINFO,_loc2_);
      }
   }
}

