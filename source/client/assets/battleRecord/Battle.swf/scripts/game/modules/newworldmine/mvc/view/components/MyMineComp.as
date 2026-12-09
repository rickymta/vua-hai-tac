package game.modules.newworldmine.mvc.view.components
{
   import com.greensock.TweenLite;
   import game.manager.UIManager;
   import game.modules.newworldmine.mvc.view.utils.GL;
   import game.modules.newworldmine.mvc.view.utils.Texture;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.utils.AutoLoadBmp;
   
   public class MyMineComp extends UISprite
   {
      
      private var _spreadAndfurl:UISprite;
      
      private var _main:UISprite;
      
      private var _icon:AutoLoadBmp;
      
      private var _giveUp:Button;
      
      private var _texts:Vector.<Label>;
      
      public function MyMineComp()
      {
         super();
         this._main = addChild(new UISprite()) as UISprite;
         var _loc1_:UISkin = this._main.addChild(UIManager.getUISkin(Texture.WIN_BLANK)) as UISkin;
         _loc1_.setSize(230,190);
         var _loc2_:UISkin = this._main.addChild(UIManager.getUISkin(Texture.TITLE_RES_STATE)) as UISkin;
         _loc2_.x = 115 - (_loc2_.width >> 1);
         _loc2_.y = -10;
         this._spreadAndfurl = addChild(new UISprite()) as UISprite;
         var _loc3_:ImgButton = this._spreadAndfurl.addChild(new ImgButton(UIManager.getMultiUISkin(Texture.BTN_SPREAD))) as ImgButton;
         _loc3_.name = NewWorldMineComp.BTN_SPREAD;
         _loc3_.visible = false;
         var _loc4_:ImgButton = this._spreadAndfurl.addChild(new ImgButton(UIManager.getMultiUISkin(Texture.BTN_FURL))) as ImgButton;
         _loc4_.name = NewWorldMineComp.BTN_FURL;
         _loc3_.x = _loc4_.x = 206;
         _loc3_.y = _loc4_.y = -20;
         this._initMineInfo();
      }
      
      private function _initMineInfo() : void
      {
         var _loc3_:Label = null;
         var _loc4_:UISkin = null;
         var _loc1_:UISkin = this._main.addChild(UIManager.getUISkin(Texture.GROUP_BG)) as UISkin;
         _loc1_.setSize(218,140);
         _loc1_.x = 6;
         _loc1_.y = 24;
         this._icon = this._main.addChild(new AutoLoadBmp()) as AutoLoadBmp;
         this._icon.x = 14;
         this._icon.y = 28;
         this._icon.filters = [FilterLib.enbaleFilter];
         this._icon.setUrl(Texture.MINE_ICON_URL_1);
         this._giveUp = this._main.addChild(new Button(GL.GIVE_UP,null,50,UIManager.getMultiUISkin(Texture.BTN_TOP_MENU))) as Button;
         this._giveUp.x = 12;
         this._giveUp.y = 78;
         this._giveUp.name = NewWorldMineComp.BTN_GIVE_UP;
         this._giveUp.visible = false;
         var _loc2_:int = 4;
         this._texts = new Vector.<Label>(_loc2_,true);
         var _loc5_:Array = [GL.OUTPUT,GL.OCCUPATION_CD,GL.PROTECTION_CD,GL.PLUNDER_CD];
         var _loc6_:int = 0;
         while(_loc6_ < _loc2_)
         {
            _loc4_ = this._main.addChild(UIManager.getUISkin(Texture.TEXT_BG)) as UISkin;
            _loc4_.setSize(160,27);
            _loc4_.x = 60;
            _loc4_.y = 30 + _loc6_ * 30;
            _loc3_ = this._main.addChild(new Label(_loc5_[_loc6_],TextFormatLib.format_0xFFB932_12px)) as Label;
            _loc3_.x = 75;
            if(_loc6_)
            {
               this._texts[_loc6_] = this._main.addChild(new Label("",TextFormatLib.format_0x00FF00_12px)) as Label;
            }
            else
            {
               this._texts[_loc6_] = this._main.addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
            }
            this._texts[_loc6_].x = 145;
            _loc3_.y = this._texts[_loc6_].y = 33 + _loc6_ * 30;
            _loc6_++;
         }
      }
      
      public function narrowing(param1:Boolean) : void
      {
         var complete:Function = null;
         var isSpread:Boolean = param1;
         complete = function():void
         {
            mouseEnabled = true;
            mouseChildren = true;
         };
         mouseEnabled = false;
         mouseChildren = false;
         if(isSpread)
         {
            TweenLite.to(this._main,0.3,{
               "x":"-" + String(this._main.width),
               "onComplete":complete
            });
            (this._spreadAndfurl.getChildAt(0) as ImgButton).visible = false;
            (this._spreadAndfurl.getChildAt(1) as ImgButton).visible = true;
         }
         else
         {
            TweenLite.to(this._main,0.3,{
               "x":String(this._main.width),
               "onComplete":complete
            });
            (this._spreadAndfurl.getChildAt(0) as ImgButton).visible = true;
            (this._spreadAndfurl.getChildAt(1) as ImgButton).visible = false;
         }
      }
      
      public function setIconOutput(param1:String, param2:String) : void
      {
         this._icon.filters = [];
         this._icon.setUrl(param1);
         this._texts[0].text = param2;
      }
      
      public function reset() : void
      {
         this._icon.filters = [FilterLib.enbaleFilter];
         this._icon.setUrl(Texture.MINE_ICON_URL_1);
         var _loc1_:* = 2;
         while(_loc1_ > -1)
         {
            this._texts[_loc1_].text = "";
            _loc1_--;
         }
      }
      
      public function get texts() : Vector.<Label>
      {
         return this._texts;
      }
   }
}

