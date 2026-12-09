package consumptiontotalmodule.mvc.view.components
{
   import consumptiontotalmodule.mvc.utils.VectorUtilities;
   import consumptiontotalmodule.mvc.view.utils.GL;
   import consumptiontotalmodule.mvc.view.utils.TextStyle;
   import consumptiontotalmodule.mvc.view.utils.TextureName;
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   
   public class RewardComp extends UISprite
   {
      
      public static const BTN:String = "btn";
      
      private var _btns:Vector.<DataButton>;
      
      private var _list:UISprite;
      
      public function RewardComp()
      {
         super();
         this._init();
      }
      
      private function _init() : void
      {
         x = 11;
         y = 267;
         addChild(UIManager.getUISkin(TextureName.REWARD_BG));
         var _loc1_:ScrollPane = addChild(new ScrollPane(516,168)) as ScrollPane;
         _loc1_.x = 7;
         _loc1_.y = 30;
         this._list = new UISprite();
         _loc1_.addToPane(this._list);
      }
      
      public function setRewardContent(param1:Vector.<Vector.<String>>) : void
      {
         var _loc3_:Sprite = null;
         var _loc4_:Icon = null;
         var _loc5_:Label = null;
         var _loc6_:TextField = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc13_:UISkin = null;
         var _loc15_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc17_:Sprite = null;
         var _loc19_:UISkin = null;
         var _loc2_:int = int(param1.length);
         this._btns = new Vector.<DataButton>(_loc2_,true);
         var _loc9_:Vector.<RegExp> = VectorUtilities.getFixedRegExp([TextStyle.R_BR,TextStyle.R_SPAN_END,TextStyle.R_SPAN_6]);
         var _loc10_:Vector.<String> = VectorUtilities.getFixedString([TextStyle.BR,TextStyle.SPAN_END,TextStyle.CLASS]);
         var _loc11_:Vector.<RegExp> = VectorUtilities.getFixedRegExp([TextStyle.R_SPAN_6,TextStyle.R_SPAN_END,TextStyle.R_CN_COMMA_DUN,TextStyle.R_BR]);
         var _loc12_:Vector.<String> = VectorUtilities.getFixedString(["","",TextStyle.CHAR_BREAK,TextStyle.CHAR_BREAK]);
         var _loc14_:Number = 66;
         var _loc18_:int = 0;
         while(_loc18_ < _loc2_)
         {
            _loc3_ = this._list.addChild(new UISprite()) as UISprite;
            _loc7_ = _loc8_ = String(param1[_loc18_][4]);
            _loc6_ = _loc3_.addChild(TextStyle.createFieldHTMLText(TextStyle.replaceStyle(_loc7_,_loc9_,_loc10_),220,0,224,0,TextStyle.INIT_CSS)) as TextField;
            _loc8_ = Globalization.getString(GL.REWARD_TIP) + TextStyle.CHAR_BREAK + TextStyle.replaceStyle(_loc8_,_loc11_,_loc12_)[0];
            _loc15_ = _loc3_.height;
            if(_loc15_ < _loc14_)
            {
               _loc15_ = _loc14_;
               _loc6_.y = (_loc15_ >> 1) - (_loc6_.height >> 1);
            }
            _loc16_ = _loc15_ >> 1;
            _loc4_ = _loc3_.addChild(new Icon()) as Icon;
            _loc4_.setData(UrlManager.getConsumptionTotalIMG(String(param1[_loc18_][3])));
            _loc4_.x = 4;
            _loc4_.y = _loc16_ - 25;
            _loc5_ = _loc3_.addChild(new Label(String(param1[_loc18_][2]),TextFormatLib.format_0xFFED89_12px)) as Label;
            _loc5_.x = 70;
            _loc5_.y = _loc16_ - (_loc5_.height >> 1);
            _loc5_.autoSize = TextFieldAutoSize.CENTER;
            _loc5_.width = 164;
            this._btns[_loc18_] = _loc3_.addChild(new DataButton(Globalization.getString(GL.REWARD),null,61,UIManager.getMultiUISkin(TextureName.BTN))) as DataButton;
            this._btns[_loc18_].data = {
               "id":String(param1[_loc18_][0]),
               "index":_loc18_,
               "tip":_loc8_
            };
            this._btns[_loc18_].x = 430;
            this._btns[_loc18_].y = _loc16_ - (this._btns[_loc18_].height >> 1);
            this._btns[_loc18_].enabled = false;
            if(_loc18_ != _loc2_ - 1)
            {
               _loc13_ = _loc3_.addChildAt(UIManager.getUISkin(TextureName.SPLIT_LINE),0) as UISkin;
               _loc13_.x = -2;
               _loc13_.y = _loc15_;
               _loc13_.setSize(502,2);
            }
            _loc3_.x = 5;
            if(_loc18_)
            {
               _loc17_ = this._list.getChildAt(_loc18_ - 1) as Sprite;
               _loc15_ = _loc17_.height < _loc14_ ? _loc14_ : _loc17_.height;
               _loc3_.y = _loc17_.y + _loc15_;
            }
            _loc18_++;
         }
         var _loc20_:int = 0;
         while(_loc20_ < 2)
         {
            _loc19_ = this._list.addChildAt(UIManager.getUISkin(TextureName.SPLIT_VERTICAL),0) as UISkin;
            _loc19_.x = 74 + _loc20_ * 164;
            _loc19_.y = 1;
            _loc19_.setSize(2,this._list.height);
            _loc20_++;
         }
      }
      
      public function changeBTNEnabled(param1:Object) : void
      {
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Boolean = false;
         var _loc2_:Vector.<Vector.<String>> = param1[0];
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = int(param1[1].gold_accum);
         var _loc5_:Array = param1[1].reward;
         var _loc6_:int = int(_loc5_.length);
         _loc7_ = 0;
         while(_loc7_ < _loc3_)
         {
            _loc9_ = true;
            if(_loc4_ < int(_loc2_[_loc7_][1]))
            {
               _loc9_ = false;
            }
            else if(_loc6_)
            {
               _loc8_ = 0;
               while(_loc8_ < _loc6_)
               {
                  if(this._btns[_loc7_].data.id == _loc5_[_loc8_])
                  {
                     this._btns[_loc7_].text = Globalization.getString(GL.REWARD_OVER);
                     _loc9_ = false;
                     break;
                  }
                  _loc8_++;
               }
            }
            this._btns[_loc7_].enabled = _loc9_;
            _loc7_++;
         }
      }
      
      public function get btns() : Vector.<DataButton>
      {
         return this._btns;
      }
   }
}

