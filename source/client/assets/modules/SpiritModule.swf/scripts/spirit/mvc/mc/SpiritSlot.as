package spirit.mvc.mc
{
   import flash.events.MouseEvent;
   import game.data.spirit.SpiritData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class SpiritSlot extends UISprite
   {
      
      public var icon:Icon;
      
      private var overbg:UISkin;
      
      public var selectbg:UISkin;
      
      private var _enable:Boolean;
      
      public function SpiritSlot(param1:UISkin = null)
      {
         super();
         this.buttonMode = true;
         var _loc2_:UISkin = param1 ? param1 : UIManager.getUISkin("formation_bg");
         _loc2_.setSize(50,50);
         addChild(_loc2_);
         this.icon = new Icon();
         addChild(this.icon);
         this.selectbg = UIManager.getUISkin("selected_general");
         this.selectbg.setSize(58,58);
         this.selectbg.x = -4;
         this.selectbg.y = -4;
         if(this.isShowToolTip)
         {
            addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
            addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         }
      }
      
      public function get isShowToolTip() : Boolean
      {
         return true;
      }
      
      private function rollOverHandler(param1:MouseEvent = null) : void
      {
         this.overbg = this.overbg || UIManager.getUISkin("focus_general");
         this.overbg.setSize(50,50);
         this.overbg.x = 0;
         this.overbg.y = 0;
         this.overbg.parent || addChild(this.overbg);
      }
      
      private function rollOutHandler(param1:MouseEvent = null) : void
      {
         this.overbg && this.overbg.parent && removeChild(this.overbg);
      }
      
      public function clearInfo() : void
      {
         this.name = "";
         this.icon.clear();
         this.rollOutHandler();
         this.setSelect(false);
      }
      
      public function setData(param1:SpiritData) : void
      {
         this.name = param1.uid;
         this.icon.setData(UrlManager.getPetIconUrl(param1.icon));
      }
      
      public function setSelect(param1:Boolean) : void
      {
         if(param1)
         {
            addChild(this.selectbg);
         }
         else
         {
            this.selectbg && this.selectbg.parent && removeChild(this.selectbg);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      override public function get width() : Number
      {
         return 50;
      }
      
      override public function get height() : Number
      {
         return 50;
      }
   }
}

