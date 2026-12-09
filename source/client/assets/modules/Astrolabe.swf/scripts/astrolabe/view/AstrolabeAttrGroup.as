package astrolabe.view
{
   import astrolabe.view.utils.TextureName;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   
   public class AstrolabeAttrGroup extends UISprite
   {
      
      private var _scH:Number;
      
      private var _content:UISprite;
      
      public function AstrolabeAttrGroup(param1:Number, param2:Array)
      {
         super();
         this._scH = param1;
         this._content = addChild(new UISprite()) as UISprite;
         this.setContent(param2);
      }
      
      public function setContent(param1:Array) : void
      {
         var _loc3_:ScrollPane = null;
         var _loc4_:UISprite = null;
         var _loc5_:int = 0;
         var _loc6_:UISprite = null;
         var _loc7_:Label = null;
         var _loc8_:int = 0;
         var _loc10_:UISkin = null;
         var _loc11_:Boolean = false;
         var _loc12_:int = 0;
         this._content.dispose();
         var _loc2_:int = int(param1.length);
         var _loc9_:Number = 25;
         if(_loc2_)
         {
            _loc3_ = this._content.addChild(new ScrollPane(198,this._scH)) as ScrollPane;
            _loc3_.x = _loc3_.y = 4;
            _loc4_ = new UISprite();
            _loc3_.addToPane(_loc4_);
            _loc5_ = 0;
            while(_loc5_ < _loc2_)
            {
               _loc6_ = _loc4_.addChild(new UISprite()) as UISprite;
               _loc6_.addChild(new Label(param1[_loc5_][0],TextFormatLib.format_0xffb932_12px)) as Label;
               _loc7_ = _loc6_.addChild(new Label(param1[_loc5_][1],TextFormatLib.format_0xFFED89_12px)) as Label;
               if(int(param1[_loc5_][2]))
               {
                  _loc8_++;
                  _loc7_.x = 96;
                  _loc6_.y = _loc8_ * _loc9_;
                  if(_loc5_ != _loc2_ - 1)
                  {
                     _loc11_ = true;
                  }
               }
               else
               {
                  _loc7_.x = 28;
                  _loc6_.x = _loc5_ % 2 * 94;
                  _loc8_ = _loc5_ >> 1;
                  if(_loc8_ == 0 || _loc12_ != _loc8_)
                  {
                     _loc11_ = true;
                  }
                  _loc12_ = _loc8_;
                  _loc6_.y = _loc8_ * _loc9_;
               }
               if(_loc11_)
               {
                  _loc10_ = _loc4_.addChildAt(UIManager.getUISkin(TextureName.SPLIT_HORIZONTAL),0) as UISkin;
                  _loc10_.y = _loc6_.y + _loc9_ - 5;
                  _loc10_.setSize(198,2);
                  _loc11_ = false;
               }
               _loc5_++;
            }
         }
      }
   }
}

