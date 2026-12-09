package union.view.component
{
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class Emblem extends UISprite
   {
      
      private var url:String;
      
      private var unionBitmap:Bitmap;
      
      private var selectSK:UISkin;
      
      private var overskin:UISkin;
      
      public function Emblem()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("icon_bg");
         addChild(_loc1_);
         this.overskin = UIManager.getUISkin("focus_general");
         this.overskin.width = 70;
         this.overskin.height = 70;
         this.overskin.visible = false;
         this.addChild(this.overskin);
         this.selectSK = UIManager.getUISkin("selected_general");
         this.selectSK.visible = false;
         this.selectSK.x = -4;
         this.selectSK.y = -4;
         this.selectSK.width = 78;
         this.selectSK.height = 78;
         this.addChild(this.selectSK);
         this.onOver = true;
      }
      
      public function setContent(param1:String) : void
      {
         if(this.url != param1)
         {
            this.url = param1;
            Core.dataLib.load([param1],this.onLoadComplete);
         }
      }
      
      private function onLoadComplete() : void
      {
         if(this.unionBitmap != null)
         {
            this.unionBitmap.parent.removeChild(this.unionBitmap);
            this.unionBitmap = null;
         }
         this.unionBitmap = Core.dataLib.getImg(this.url);
         this.unionBitmap.x = 0;
         this.unionBitmap.y = 0;
         this.addChild(this.unionBitmap);
      }
      
      public function set selected(param1:Boolean) : void
      {
         this.selectSK.visible = param1;
      }
      
      public function get selected() : Boolean
      {
         return this.selectSK.visible;
      }
      
      private function onRollOverHandler(param1:MouseEvent) : void
      {
         if(!this.selected)
         {
            this.overskin.visible = true;
         }
      }
      
      private function onRollOutHandler(param1:MouseEvent) : void
      {
         this.overskin.visible = false;
      }
      
      public function set onOver(param1:Boolean) : void
      {
         this.addEventListener(MouseEvent.ROLL_OVER,this.onRollOverHandler);
         this.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutHandler);
      }
   }
}

