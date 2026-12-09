package game.modules.user.view.soulTransfer
{
   import flash.events.MouseEvent;
   import flash.utils.Timer;
   import game.manager.UIManager;
   import game.modules.user.HeroSoulTansferStringConst;
   import game.modules.user.model.HeroSoulTransferConfigData;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.equipList.HeroStandAnimationWithToolTip;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.window.ScaleWindow;
   
   public class HeroSoulTransferSuccWindow extends ScaleWindow
   {
      
      public static const NAME:String = "HeroSoulTransferSuccWindow";
      
      public var ok:Button;
      
      public var stand:HeroStandAnimationWithToolTip;
      
      public var skin:UISkin;
      
      private var timer:Timer;
      
      public function HeroSoulTransferSuccWindow()
      {
         super(UIManager.getUISkin("hero_soul_transfer_line_back"));
         this.setSize(212,337);
         this.addUI();
      }
      
      private function addUI() : void
      {
         this.ok = new Button(HeroSoulTansferStringConst.soulTransfer_3,null,120,UIManager.getMultiUISkin("button_big"));
         this.ok.x = 67;
         this.ok.y = 340;
         this.ok.width = 76;
         this.ok.height = 30;
         this.addChild(this.ok);
         this.ok.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         this.stand = new HeroStandAnimationWithToolTip();
         this.stand.x = 46;
         this.stand.y = 62;
         this.addChild(this.stand);
         this.skin = UIManager.getUISkin("hero_soul_transfer_succ");
         this.skin.x = -76;
         this.skin.y = -60;
         this.addChild(this.skin);
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         this.stand = null;
         this.ok = null;
         this.close();
      }
      
      override public function show(param1:Object) : void
      {
         var _loc2_:HeroSoulTransferConfigData = param1 as HeroSoulTransferConfigData;
         if(_loc2_)
         {
            this.stand.refresh(_loc2_.afterTransferTid);
         }
         super.show(param1);
      }
      
      override public function get posWidth() : Number
      {
         return 212;
      }
      
      override public function get posHeight() : Number
      {
         return 337;
      }
   }
}

