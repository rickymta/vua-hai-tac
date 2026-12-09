package manlymodule.mvc.view.components
{
   import flash.display.MovieClip;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import manlymodule.mvc.model.vo.IslandVO;
   import manlymodule.mvc.view.utils.GL;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class IslandInfoComp extends UISprite
   {
      
      private var _nameLabel:Label;
      
      private var _levelLabel:Label;
      
      private var _icon:Icon;
      
      private var _w:Number = 200;
      
      private var _h:Number;
      
      public function IslandInfoComp()
      {
         super();
         this._w = 200;
         this._h = 360;
         this.mouseChildren = false;
         this.mouseEnabled = false;
         var _loc1_:UISkin = addChild(UIManager.getUISkin("info_bg_manly")) as UISkin;
         _loc1_.setSize(this._w,this._h);
         var _loc2_:Label = addChild(new Label(GL.MANLYMODULE18,TextFormatLib.format_0xFFB932_14px_center)) as Label;
         _loc2_.x = 0;
         _loc2_.y = 20;
         _loc2_.width = this._w;
         _loc2_.autoSize = TextFieldAutoSize.CENTER;
         this._nameLabel = addChild(new Label("",TextFormatLib.format_0xFFF600_14px)) as Label;
         this._nameLabel.x = 0;
         this._nameLabel.y = 40;
         this._nameLabel.width = this._w;
         this._nameLabel.autoSize = TextFieldAutoSize.CENTER;
         var _loc3_:Label = addChild(new Label(GL.MANLYMODULE19,TextFormatLib.format_0xFFB932_14px_center)) as Label;
         _loc3_.x = 0;
         _loc3_.y = 70;
         _loc3_.width = this._w;
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         this._levelLabel = addChild(new Label("",TextFormatLib.format_0x22ff56_14px)) as Label;
         this._levelLabel.x = 0;
         this._levelLabel.y = 90;
         this._levelLabel.width = this._w;
         this._levelLabel.autoSize = TextFieldAutoSize.CENTER;
         var _loc4_:Label = addChild(new Label(GL.MANLYMODULE20,TextFormatLib.format_0xFFB932_14px_center)) as Label;
         _loc4_.x = 0;
         _loc4_.y = 120;
         _loc4_.width = this._w;
         _loc4_.autoSize = TextFieldAutoSize.CENTER;
         this._icon = addChild(new Icon()) as Icon;
         this._icon.x = 0;
         this._icon.y = 140;
      }
      
      public function update(param1:IslandVO) : void
      {
         this._nameLabel.text = param1.name;
         this._levelLabel.text = "Lv." + String(param1.id);
         this._icon.setData(param1.iconURL,this._iconLoadEnd);
         if(Core.dataLib.chkData(param1.bossURL))
         {
            this._loadEnd(param1.bossURL);
         }
         else
         {
            Core.dataLib.load([param1.bossURL],this._loadEnd,null,null,0,null,0,0,param1.bossURL);
         }
      }
      
      private function _loadEnd(param1:String) : void
      {
         var _loc2_:MovieClip = addChild(Core.dataLib.getObject(param1) as MovieClip) as MovieClip;
         _loc2_.play();
         _loc2_.x = this._w / 2;
         _loc2_.y = this._h - this._h / 6;
      }
      
      private function _iconLoadEnd() : void
      {
         this._icon.x = this._w - this._icon.width >> 1;
         this._icon.y = this._h - this._icon.height - 10;
      }
   }
}

