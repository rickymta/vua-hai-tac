package worldboat.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class BoatStrengthComp extends UISprite
   {
      
      public static var boatStrengthGold:int;
      
      private var iconBg:UISkin;
      
      public var lvlComp:BoatLvlComp;
      
      public var attComp:BoatProComp;
      
      public var strongAttComp:BoatProComp;
      
      public var defComp:BoatProComp;
      
      public var strongDefComp:BoatProComp;
      
      public var hpComp:BoatProComp;
      
      public var strongHpComp:BoatProComp;
      
      private var lineBg:UISkin;
      
      private var compBg:UISkin;
      
      private var attLb:Label;
      
      private var defLb:Label;
      
      private var hpLb:Label;
      
      private var proTxt:UISkin;
      
      private var boatStrLvlBtn:Button;
      
      private var boatChangeBtn:Button;
      
      public var costBelly:int;
      
      public var costGold:int;
      
      public var costBellyAdd:int;
      
      public var costGoldAdd:int;
      
      public var costYueLi:int;
      
      public var costYueLiAdd:int;
      
      public var attAdd:int;
      
      public var defAdd:int;
      
      public var hpAdd:int;
      
      public var boat:MovieClip;
      
      public var boatName:Label;
      
      public var boatLvl:int;
      
      public var _lightEffect:MovieClip;
      
      public var boatCurFaceId:int;
      
      public var leftStrNumLb:Label;
      
      public var leftStrongStrNumLb:Label;
      
      public var _batchStrengthen:BoatBatchStrengthenWindow;
      
      public function BoatStrengthComp()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.iconBg = UIManager.getUISkin("worldBoatStrengthenIconBg");
         this.iconBg.x = 0;
         this.iconBg.y = 20;
         addChild(this.iconBg);
         var _loc1_:TextFormat = new TextFormat("Verdana",14,16774656);
         _loc1_.letterSpacing = 3;
         this.boatName = new Label("",_loc1_,null,false);
         this.boatName.width = 300;
         this.boatName.x = 33;
         this.boatName.y = this.iconBg.y + 260;
         addChild(this.boatName);
         this.boatName.autoSize = "center";
         this.proTxt = UIManager.getUISkin("worldBoatStrengthenValueTxt");
         this.proTxt.x = 355;
         this.proTxt.y = 115;
         addChild(this.proTxt);
         this.compBg = UIManager.getUISkin("worldBoatStrengthenCompBg");
         this.compBg.width = 320;
         this.compBg.height = 265;
         this.compBg.x = 355;
         this.compBg.y = 140;
         addChild(this.compBg);
         this.boat = new MovieClip();
         this.boat.x = 170;
         this.boat.y = 325;
         addChild(this.boat);
         this.lineBg = UIManager.getUISkin("worldBoatStrengthenProBg");
         this.lineBg.width = 300;
         this.lineBg.height = 80;
         this.lineBg.x = 370;
         this.lineBg.y = 145;
         addChild(this.lineBg);
         this.lvlComp = new BoatLvlComp();
         this.lvlComp.x = 355;
         this.lvlComp.y = 25;
         addChild(this.lvlComp);
         this.attComp = new BoatProComp(1,1);
         this.attComp.x = 365;
         this.attComp.y = 145;
         addChild(this.attComp);
         this.strongAttComp = new BoatProComp(1,2);
         this.strongAttComp.x = this.attComp.x + 130;
         this.strongAttComp.y = this.attComp.y;
         addChild(this.strongAttComp);
         this.lineBg = UIManager.getUISkin("worldBoatStrengthenProBg");
         this.lineBg.width = 300;
         this.lineBg.height = 80;
         this.lineBg.x = 370;
         this.lineBg.y = 145 + 85;
         addChild(this.lineBg);
         this.defComp = new BoatProComp(2,1);
         this.defComp.x = 365;
         this.defComp.y = this.lineBg.y;
         addChild(this.defComp);
         this.strongDefComp = new BoatProComp(2,2);
         this.strongDefComp.x = this.defComp.x + 130;
         this.strongDefComp.y = this.defComp.y;
         addChild(this.strongDefComp);
         this.lineBg = UIManager.getUISkin("worldBoatStrengthenProBg");
         this.lineBg.width = 300;
         this.lineBg.height = 80;
         this.lineBg.x = 370;
         this.lineBg.y = 145 + 85 + 85;
         addChild(this.lineBg);
         this.hpComp = new BoatProComp(3,1);
         this.hpComp.x = 365;
         this.hpComp.y = this.lineBg.y;
         addChild(this.hpComp);
         this.strongHpComp = new BoatProComp(3,2);
         this.strongHpComp.x = this.hpComp.x + 130;
         this.strongHpComp.y = this.hpComp.y;
         addChild(this.strongHpComp);
         this.attLb = new Label(Globalization.getString("worldBoatStr.20"),TextFormatLib.format_0xFFB932_14px);
         this.attLb.x = 375;
         this.attLb.y = 175;
         addChild(this.attLb);
         this.defLb = new Label(Globalization.getString("worldBoatStr.21"),TextFormatLib.format_0xFFB932_14px);
         this.defLb.x = this.attLb.x;
         this.defLb.y = 145 + 85 + 30;
         addChild(this.defLb);
         this.hpLb = new Label(Globalization.getString("worldBoatStr.22"),TextFormatLib.format_0xFFB932_14px);
         this.hpLb.x = this.attLb.x;
         this.hpLb.y = 145 + 85 + 30 + 85;
         addChild(this.hpLb);
         this.boatStrLvlBtn = new Button(Globalization.getString("worldBoatStr.23"),TextFormatLib.format_0xFFB932_12px,90);
         this.boatStrLvlBtn.x = 80;
         this.boatStrLvlBtn.y = 370;
         this.boatChangeBtn = new Button(Globalization.getString("worldBostStr.24"),TextFormatLib.format_0xFFB932_12px,90);
         this.boatChangeBtn.x = this.boatStrLvlBtn.x + 50;
         this.boatChangeBtn.y = this.boatStrLvlBtn.y + 15;
         addChild(this.boatChangeBtn);
         this.boatChangeBtn.addEventListener(MouseEvent.CLICK,this.chageBoatHandler);
         this.leftStrNumLb = new Label("",TextFormatLib.format_0xffed98_12px);
         this.leftStrNumLb.x = 375 - 10;
         this.leftStrNumLb.y = this.hpLb.y + 60;
         addChild(this.leftStrNumLb);
         this.leftStrongStrNumLb = new Label("",TextFormatLib.format_0xffed98_12px);
         this.leftStrongStrNumLb.x = this.leftStrNumLb.x + 160;
         this.leftStrongStrNumLb.y = this.leftStrNumLb.y;
         addChild(this.leftStrongStrNumLb);
         this.proAddXml();
         this._batchStrengthen = new BoatBatchStrengthenWindow(this.sendStrengthInFo);
      }
      
      public function sendStrengthInFo(param1:Object) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_STRENGTHEN_WORLDBOAT,param1);
      }
      
      public function addLightEffect() : void
      {
         if(this._lightEffect != null)
         {
            this._lightEffect.gotoAndStop(1);
            if(this._lightEffect.parent)
            {
               this._lightEffect.parent.removeChild(this._lightEffect);
            }
         }
         this._lightEffect = AssetManager.getMc("HaloTips");
         this._lightEffect.gotoAndStop(1);
         this._lightEffect.mouseChildren = false;
         this._lightEffect.mouseEnabled = false;
         this._lightEffect.x = this.boatChangeBtn.x;
         this._lightEffect.y = this.boatChangeBtn.y;
         addChild(this._lightEffect);
         this._lightEffect.gotoAndPlay(1);
      }
      
      public function updateBoatFace(param1:int) : void
      {
         if(this.boat != null)
         {
            if(this.boat.parent)
            {
               this.boat.parent.removeChild(this.boat);
            }
            this.boat = new MovieClip();
            this.boat = AssetManager.getMc("crossservershipfightmodule.Front_" + param1);
            this.boat.x = 170;
            this.boat.y = 255;
            addChild(this.boat);
         }
      }
      
      private function chageBoatHandler(param1:MouseEvent) : void
      {
         var maxFace:int = 0;
         var boatComp:BoatChangeWindow = null;
         var e:MouseEvent = param1;
         if(this._lightEffect != null)
         {
            this._lightEffect.gotoAndStop(1);
            if(this._lightEffect.parent)
            {
               this._lightEffect.parent.removeChild(this._lightEffect);
            }
         }
         maxFace = int(XmlManager.worldBoat.children().(@boatLevel == boatLvl).attribute("boatImg"));
         boatComp = new BoatChangeWindow(maxFace,this.boatCurFaceId);
         PopUpCenter.removePopUp(BoatChangeWindow.NAME);
         PopUpCenter.addPopUp(BoatChangeWindow.NAME,boatComp,true);
      }
      
      private function proAddXml() : void
      {
         var _loc1_:XML = XmlManager.worldBoatWar.children()[0];
         this.costBelly = _loc1_.attribute("boatBelly");
         this.costBellyAdd = _loc1_.attribute("boatBellyAdd");
         this.costGold = _loc1_.attribute("boatGold");
         this.costGoldAdd = _loc1_.attribute("boatGoldAdd");
         this.costYueLi = _loc1_.attribute("boatExperience");
         this.costYueLiAdd = _loc1_.attribute("nepExperienceAdd");
         this.attAdd = _loc1_.attribute("boatAttack");
         this.defAdd = _loc1_.attribute("boatDefence");
         this.hpAdd = _loc1_.attribute("boatLife");
      }
      
      public function updateCostNum(param1:Object) : void
      {
         var _loc2_:int = int(param1.gold_att_count);
         var _loc3_:int = int(param1.gold_def_count);
         var _loc4_:int = int(param1.gold_hp_count);
         var _loc5_:int = int(param1.normal_att_count);
         var _loc6_:int = int(param1.normal_def_count);
         var _loc7_:int = int(param1.normal_hp_count);
         this.attComp.updataCost(_loc5_,1,this.costBelly,this.costBellyAdd,this.costYueLi,this.costYueLiAdd);
         this.strongAttComp.updataCost(_loc2_,2,this.costGold,this.costGoldAdd,this.costYueLi,this.costYueLiAdd);
         this.defComp.updataCost(_loc6_,1,this.costBelly,this.costBellyAdd,this.costYueLi,this.costYueLiAdd);
         this.strongDefComp.updataCost(_loc3_,2,this.costGold,this.costGoldAdd,this.costYueLi,this.costYueLiAdd);
         this.hpComp.updataCost(_loc7_,1,this.costBelly,this.costBellyAdd,this.costYueLi,this.costYueLiAdd);
         this.strongHpComp.updataCost(_loc4_,2,this.costGold,this.costGoldAdd,this.costYueLi,this.costYueLiAdd);
         this.attComp.proValueLb.text = "+" + this.attAdd;
         this.strongAttComp.proValueLb.text = "+" + this.attAdd;
         this.defComp.proValueLb.text = "+" + this.defAdd;
         this.strongDefComp.proValueLb.text = "+" + this.defAdd;
         this.hpComp.proValueLb.text = "+" + this.hpAdd;
         this.strongHpComp.proValueLb.text = "+" + this.hpAdd;
      }
   }
}

