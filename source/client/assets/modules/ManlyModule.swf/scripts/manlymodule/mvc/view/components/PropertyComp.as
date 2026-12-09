package manlymodule.mvc.view.components
{
   import flash.display.MovieClip;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class PropertyComp extends UISprite
   {
      
      private var _nums:Vector.<Label>;
      
      private var valueNum:int;
      
      public function PropertyComp()
      {
         var _loc2_:MovieClip = null;
         var _loc3_:UISkin = null;
         var _loc4_:UISkin = null;
         var _loc5_:Label = null;
         super();
         var _loc1_:Array = [];
         if(MainData.getInstance().manlyData.manlyLv != 0)
         {
            _loc1_ = [TextFormatLib.format_0xffeb0d_18px,TextFormatLib.format_0x39fe47_18px,TextFormatLib.format_0xc1263f_18px,TextFormatLib.format_0xf12bfd_18px,TextFormatLib.format_0x207CED_18px];
         }
         else
         {
            _loc1_ = [TextFormatLib.format_0xffeb0d_18px,TextFormatLib.format_0x39fe47_18px,TextFormatLib.format_0xc1263f_18px,TextFormatLib.format_0xf12bfd_18px];
         }
         this.valueNum = _loc1_.length;
         this._nums = new Vector.<Label>();
         var _loc6_:int = 0;
         while(_loc6_ < this.valueNum)
         {
            _loc3_ = addChild(UIManager.getUISkin("text_bg_3")) as UISkin;
            _loc3_.setSize(220,28);
            _loc2_ = addChild(AssetManager.getMc("manlymodule.Property" + _loc6_)) as MovieClip;
            _loc2_.y = _loc6_ * 66;
            _loc3_.x = 40;
            _loc3_.y = _loc2_.y + (_loc2_.height - _loc3_.height >> 1);
            _loc4_ = addChild(UIManager.getUISkin("ManlyModulePropertyTitle" + _loc6_)) as UISkin;
            _loc4_.y = _loc3_.y + (_loc3_.height - _loc4_.height >> 1);
            _loc5_ = addChild(new Label("",_loc1_[_loc6_])) as Label;
            _loc5_.x = 160;
            if(_loc6_ == 3)
            {
               _loc4_.x = 68;
               _loc4_.y -= 5;
               _loc5_.y = _loc4_.y + 8;
            }
            else if(_loc6_ == 4)
            {
               _loc3_.y -= 11;
               _loc2_.x -= 12;
               _loc2_.y -= 11;
               _loc4_.x = 47;
               _loc4_.y -= 10;
               _loc5_.y = _loc4_.y + 11;
            }
            else
            {
               _loc4_.x = 76;
               _loc5_.y = _loc4_.y + 1;
            }
            this._nums[_loc6_] = _loc5_;
            _loc6_++;
         }
      }
      
      public function updateNums(param1:Array) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.valueNum)
         {
            this._nums[_loc2_].text = param1[_loc2_];
            _loc2_++;
         }
      }
   }
}

