package teamchallengeentermodule.teamchallengechoosecopy.mvc.view.components
{
   import flash.filters.ColorMatrixFilter;
   import game.data.AbyssCopysData;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import teamchallengeentermodule.utils.GL;
   import teamchallengeentermodule.utils.Texture;
   import util.ViewUtilities;
   
   public class CopySummaryComp extends UISprite
   {
      
      public static const BTN_ICON:String = "btnIconCopySummaryComp";
      
      private var _icon:Icon;
      
      private var _copyLevel:TitleContentComp;
      
      private var _copyName:TitleContentComp;
      
      private var _data:AbyssCopysData;
      
      public function CopySummaryComp(param1:String = null, param2:String = "", param3:String = "")
      {
         super();
         var _loc4_:UISkin = addChild(UIManager.getUISkin(Texture.GROUP_BG)) as UISkin;
         _loc4_.setSize(215,195);
         var _loc5_:UISkin = addChild(UIManager.getUISkin(Texture.ICON_BG)) as UISkin;
         _loc5_.setSize(200,110);
         _loc5_.x = _loc5_.y = 8;
         this._icon = addChild(new Icon()) as Icon;
         this._icon.x = this._icon.y = 10;
         if(param1)
         {
            this._icon.setData(param1);
         }
         this._copyLevel = addChild(new TitleContentComp(63,26,138,27,GL.COPY_LV,param2,TextFormatLib.format_0xebce82_12px,TextFormatLib.format_0x00FF00_12px_center_verdana)) as TitleContentComp;
         this._copyName = addChild(new TitleContentComp(63,26,138,27,GL.COPY_NAME,param3,TextFormatLib.format_0xebce82_12px,TextFormatLib.format_0xFFED89_12px_center)) as TitleContentComp;
         this._copyLevel.x = this._copyName.x = 4;
         this._copyLevel.y = 120;
         this._copyName.y = 155;
      }
      
      public function setData(param1:AbyssCopysData) : void
      {
         this._icon.setData(param1.iconURL);
         if(param1.state == 2)
         {
            this._icon.filters = [new ColorMatrixFilter([0.31,0.61,0.08,0,0,0.31,0.61,0.08,0,0,0.31,0.61,0.08,0,0,0,0,0,1,0])];
         }
         else if(param1.state == 3)
         {
            this._icon.filters = [];
         }
         this._icon.name = BTN_ICON;
         ViewUtilities.convertButtonMode(this._icon);
         this._copyLevel.contentLable.text = String(param1.level);
         this._copyName.contentLable.text = param1.name;
         this._data = param1;
      }
      
      public function get data() : AbyssCopysData
      {
         return this._data;
      }
   }
}

