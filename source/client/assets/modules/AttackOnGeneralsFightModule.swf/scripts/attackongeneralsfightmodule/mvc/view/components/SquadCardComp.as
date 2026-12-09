package attackongeneralsfightmodule.mvc.view.components
{
   import attackongeneralsfightmodule.mvc.view.utils.GL;
   import attackongeneralsfightmodule.mvc.view.utils.Texture;
   import com.greensock.TweenLite;
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.ViewUtilities;
   
   public class SquadCardComp extends UISprite
   {
      
      private var _squadIcon:Icon;
      
      private var _squadName:Label;
      
      private var _maskUI:UISkin;
      
      private var _selected:UISkin;
      
      private var _id:uint;
      
      private var _cd:Boolean;
      
      private var _enable:Boolean;
      
      public function SquadCardComp(param1:uint)
      {
         super();
         this._cd = false;
         this._id = param1;
         addChild(UIManager.getUISkin(Texture.HERO_BG));
         this._selected = addChild(UIManager.getUISkin(Texture.HERO_SELECTED)) as UISkin;
         this._selected.visible = false;
         this._selected.x = this._selected.y = -10;
         var _loc2_:Sprite = addChild(new Sprite()) as Sprite;
         var _loc3_:UISkin = _loc2_.addChild(UIManager.getUISkin(Texture.ICON_BG)) as UISkin;
         _loc3_.setSize(50,50);
         this._squadIcon = _loc2_.addChild(new Icon()) as Icon;
         _loc2_.x = 10;
         _loc2_.y = 4;
         this._squadName = addChild(new Label(GL.SQUAD + this._id,TextFormatLib.format_0xffb932_12px_center)) as Label;
         this._squadName.x = 0;
         this._squadName.y = 52;
         this._squadName.autoSize = TextFieldAutoSize.CENTER;
         this._squadName.width = 70;
         this._maskUI = addChild(UIManager.getUISkin(Texture.HERO_MASK)) as UISkin;
      }
      
      public function updateData(param1:String) : void
      {
         this._squadIcon.setData(param1);
         this._enable = true;
         this.enableCard(this._enable);
      }
      
      public function reset() : void
      {
         this._squadIcon.setData(null);
         this._enable = false;
         this.enableCard(this._enable);
      }
      
      public function enableCard(param1:Boolean) : void
      {
         if(!this._cd)
         {
            if(param1)
            {
               this._maskUI.scaleY = 1;
               this._maskUI.visible = false;
               ViewUtilities.convertButtonMode(this);
            }
            else
            {
               this._maskUI.scaleY = 1;
               this._maskUI.visible = true;
               ViewUtilities.removeButtonMode(this);
            }
         }
      }
      
      public function cdPlay(param1:Number) : void
      {
         var onFinishTween:Function = null;
         var duration:Number = param1;
         onFinishTween = function():void
         {
            _cd = false;
            enableCard(_enable);
         };
         this.enableCard(false);
         this._cd = true;
         TweenLite.to(this._maskUI,duration,{
            "scaleY":0.04,
            "onComplete":onFinishTween
         });
      }
      
      public function get selected() : UISkin
      {
         return this._selected;
      }
      
      public function get id() : uint
      {
         return this._id;
      }
      
      public function get maskUI() : UISkin
      {
         return this._maskUI;
      }
      
      public function get cd() : Boolean
      {
         return this._cd;
      }
      
      public function set cd(param1:Boolean) : void
      {
         this._cd = param1;
      }
   }
}

