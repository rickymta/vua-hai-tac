package astrolabe.view
{
   import astrolabe.events.AstrolabeEvent;
   import astrolabe.utill.AstrolabeUtill;
   import astrolabe.view.tips.BigMainStarTips;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   
   public class BigMianStar extends UISprite
   {
      
      private var background:MovieClip;
      
      private var levelUpBtn:Button;
      
      private var _basicLv:int;
      
      private var _basicStep:int;
      
      private var _nextLvID:int;
      
      public function BigMianStar()
      {
         super();
         this.levelUpBtn = new Button("",null,56,UIManager.getMultiUISkin("AstrolabeMainUpgrade"));
         this.levelUpBtn.addEventListener(MouseEvent.CLICK,this.clickBtn);
         this.levelUpBtn.x = 6;
         this.levelUpBtn.y = 70;
         this.levelUpBtn.graphics.beginFill(16711680,0);
         this.levelUpBtn.graphics.drawRect(-15,-80,80,80);
         this.levelUpBtn.graphics.endFill();
         this.addChild(this.levelUpBtn);
         this.addEventListener(MouseEvent.ROLL_OUT,this.roll_out);
         this.addEventListener(MouseEvent.ROLL_OVER,this.roll_over);
      }
      
      public function roll_over(param1:MouseEvent) : void
      {
         BigMainStarTips.instance.show({"tipPoint":localToGlobal(new Point(67,0))});
      }
      
      protected function roll_out(param1:MouseEvent) : void
      {
         BigMainStarTips.instance.hide();
      }
      
      public function get nextLvID() : int
      {
         return this._nextLvID;
      }
      
      public function get basicStep() : int
      {
         return this._basicStep;
      }
      
      public function get basicLv() : int
      {
         return this._basicLv;
      }
      
      public function setLv(param1:int) : void
      {
         var mainTrayXML:XML = null;
         var starsIDArray:Array = null;
         var nextStarXml:XML = null;
         var lv:int = param1;
         this._basicStep = lv / AstrolabePlateContent.STEPSIZE + 1;
         this._basicLv = lv % AstrolabePlateContent.STEPSIZE;
         mainTrayXML = XmlManager.trayMain.elements().(@mainStage == _basicStep)[0];
         starsIDArray = String(mainTrayXML.@mainIDGroup).split(",");
         nextStarXml = AstrolabeUtill.getMainStarXmlByMainLv(lv + 1);
         this._nextLvID = nextStarXml == null ? -1 : int(nextStarXml.@astId);
         this.background && this.background.parent && this.background.parent.removeChild(this.background);
         this.background = AssetManager.getMc("AstrolabeMainStarIcn_" + mainTrayXML.@picID);
         this.background.x = 32;
         this.background.y = 30;
         addChildAt(this.background,0);
      }
      
      protected function clickBtn(param1:MouseEvent) : void
      {
         var _loc2_:AstrolabeEvent = new AstrolabeEvent(AstrolabeEvent.LEVEUP_MIANSTAR);
         this.dispatchEvent(_loc2_);
      }
   }
}

