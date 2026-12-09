package teamchallengeentermodule.teamchallengechoosecopy.mvc.view.components
{
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import teamchallengeentermodule.utils.Texture;
   
   public class TitleContentComp extends UISprite
   {
      
      private var _contentLable:Label;
      
      public function TitleContentComp(param1:Number, param2:Number, param3:Number, param4:Number, param5:String = "", param6:String = "", param7:TextFormat = null, param8:TextFormat = null)
      {
         super();
         var _loc9_:UISkin = addChild(UIManager.getUISkin(Texture.TEXT_BG)) as UISkin;
         _loc9_.setSize(param1 + 2 + param3,param4);
         var _loc10_:UISkin = addChild(UIManager.getUISkin(Texture.TITLE_BG_2)) as UISkin;
         _loc10_.setSize(param1,param2);
         var _loc11_:Label = addChild(new Label(param5,param7)) as Label;
         _loc11_.y = 2;
         _loc11_.width = param1;
         this._contentLable = addChild(new Label(param6,param8)) as Label;
         this._contentLable.x = param1 + 2;
         this._contentLable.y = 3;
         this._contentLable.autoSize = TextFieldAutoSize.CENTER;
         this._contentLable.width = param3;
      }
      
      public function get contentLable() : Label
      {
         return this._contentLable;
      }
   }
}

