package groupswitchmodule.mvc.view.components
{
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import groupswitchmodule.mvc.view.utils.TextureName;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.utils.AutoLoadBmp;
   import util.VectorUtilities;
   import util.ViewUtilities;
   
   public class GroupIconComp extends UISprite
   {
      
      private var _selected:Boolean;
      
      private var _bg:Vector.<UISkin>;
      
      public function GroupIconComp(param1:String, param2:String)
      {
         var len:int;
         var bgName:Vector.<String>;
         var i:int;
         var titleLabel:Label;
         var bgW:int = 0;
         var bgH:int = 0;
         var pic:AutoLoadBmp = null;
         var url:String = param1;
         var title:String = param2;
         super();
         ViewUtilities.convertButtonMode(this);
         bgW = 108;
         bgH = 99;
         len = 2;
         this._bg = new Vector.<UISkin>(len,true);
         bgName = VectorUtilities.getFixedString([TextureName.ICON_BG,TextureName.ICON_SELECTED_BG]);
         i = len - 1;
         while(i > -1)
         {
            this._bg[i] = addChild(UIManager.getUISkin(bgName[i])) as UISkin;
            this._bg[i].setSize(bgW,bgH);
            i--;
         }
         this._bg[1].visible = false;
         titleLabel = addChild(new Label(title,TextFormatLib.format_0xFFB932_12px)) as Label;
         titleLabel.y = 0;
         titleLabel.autoSize = TextFieldAutoSize.CENTER;
         titleLabel.width = bgW;
         pic = addChild(new AutoLoadBmp()) as AutoLoadBmp;
         pic.setUrl(url,function():void
         {
            pic.x = bgW - pic.width >> 1;
            pic.y = 18 + (bgH - 18 - pic.height >> 1);
         });
      }
      
      public function get selected() : Boolean
      {
         return this._selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         if(param1)
         {
            this._bg[0].visible = false;
            this._bg[1].visible = true;
         }
         else
         {
            this._bg[0].visible = true;
            this._bg[1].visible = false;
         }
         this._selected = param1;
      }
   }
}

