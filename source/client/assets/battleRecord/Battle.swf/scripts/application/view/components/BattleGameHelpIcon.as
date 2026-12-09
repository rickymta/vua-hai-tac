package application.view.components
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import util.DisplayHelper;
   
   public class BattleGameHelpIcon extends UISprite
   {
      
      private var imageSkinName:String;
      
      private var imageSkin:UISkin;
      
      private var mouseOverSkin:UISkin;
      
      private var mouseClickSkin:UISkin;
      
      public var clickCallBack:Function;
      
      private var mouseOverSkinName:String = "slot_focus";
      
      private var mouseClickSkinName:String = "slot_select";
      
      public function BattleGameHelpIcon()
      {
         super();
         this.mouseOverSkin = UIManager.getUISkin(this.mouseOverSkinName);
         this.mouseClickSkin = UIManager.getUISkin(this.mouseClickSkinName);
         this.buttonMode = true;
      }
      
      public function show(param1:String) : void
      {
         this.imageSkinName = param1;
         DisplayHelper.removeFromStage(this.imageSkin);
         this.imageSkin = UIManager.getUISkin(param1);
         if(this.imageSkin)
         {
            this.addChild(this.imageSkin);
         }
         this.imageSkin.parent.setChildIndex(this.imageSkin,0);
         this.addListeners();
      }
      
      public function resetState() : void
      {
         DisplayHelper.removeFromStage(this.mouseOverSkin);
         DisplayHelper.removeFromStage(this.mouseClickSkin);
         this.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         this.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.removeEventListener(MouseEvent.CLICK,this.onMouseClick);
         this.addListeners();
      }
      
      private function addListeners() : void
      {
         this.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.addEventListener(MouseEvent.CLICK,this.onMouseClick);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         this.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         DisplayHelper.removeFromStage(this.mouseOverSkin);
         DisplayHelper.removeFromStage(this.mouseClickSkin);
         this.mouseOverSkin.x = 1;
         this.mouseOverSkin.y = 1;
         this.addChild(this.mouseOverSkin);
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         DisplayHelper.removeFromStage(this.mouseOverSkin);
         DisplayHelper.removeFromStage(this.mouseClickSkin);
         this.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         this.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         DisplayHelper.removeFromStage(this.mouseOverSkin);
         if(this.mouseClickSkin.parent == null)
         {
            this.addChild(this.mouseClickSkin);
         }
         this.mouseClickSkin.x = -2;
         this.mouseClickSkin.y = -2;
         this.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         this.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.removeEventListener(MouseEvent.CLICK,this.onMouseClick);
         if(this.clickCallBack != null)
         {
            this.clickCallBack();
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.mouseOverSkin = null;
         this.mouseClickSkin = null;
         this.imageSkin = null;
         this.buttonMode = false;
         this.clickCallBack = null;
      }
   }
}

