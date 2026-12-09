package pushtowerfight.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.ModelUtilities;
   import util.time.TimeManager;
   
   public class HelpTowerWin extends PopUpWindow
   {
      
      public static const NAME:String = "HelpTowerWin";
      
      public var node:XML;
      
      public function HelpTowerWin()
      {
         var _loc1_:XML = null;
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:Number = NaN;
         var _loc6_:String = null;
         var _loc7_:Number = NaN;
         var _loc20_:String = null;
         var _loc21_:Array = null;
         var _loc22_:Array = null;
         super(466,372);
         setTitleImageData(UIManager.getUISkin("helpTitle").bitmapData);
         var _loc8_:Number = Number(TimeManager.getInstance().getTime());
         var _loc9_:XMLList = XmlManager.getXml("tuitu").children();
         var _loc10_:* = int(_loc9_.length() - 1);
         while(_loc10_ > -1)
         {
            _loc1_ = _loc9_[_loc10_];
            _loc2_ = String(_loc1_.@time).split(",");
            _loc6_ = _loc2_[1];
            _loc5_ = Number(ModelUtilities.timeStringToNumber(_loc2_[0]));
            _loc7_ = Number(ModelUtilities.timeStringToNumber(_loc2_[2]));
            if(_loc8_ >= _loc5_ && _loc8_ <= _loc7_)
            {
               break;
            }
            _loc10_--;
         }
         _loc3_ = ModelUtilities.timeStringToArray(_loc6_);
         _loc4_ = ModelUtilities.timeStringToArray(_loc2_[2]);
         var _loc11_:UISkin = UIManager.getUISkin("group_bg");
         _loc11_.x = 20;
         _loc11_.y = 40;
         _loc11_.setSize(420,290);
         addChild(_loc11_);
         var _loc12_:Label = new Label("",TextFormatLib.format_0xffed89_14px,[FilterLib.glow_0x272727]);
         _loc12_.x = 30;
         _loc12_.y = 48;
         _loc12_.width = 395;
         _loc12_.wordWrap = true;
         _loc12_.multiline = true;
         _loc12_.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.34"),_loc3_[0],_loc3_[1],_loc3_[2],_loc3_[3],_loc3_[4],_loc3_[5]);
         addChild(_loc12_);
         var _loc13_:Label = new Label("",TextFormatLib.format_0xffed89_14px,[FilterLib.glow_0x272727]);
         _loc13_.x = 30;
         _loc13_.y = _loc12_.y + _loc12_.height - 2;
         _loc13_.width = 395;
         _loc13_.wordWrap = true;
         _loc13_.multiline = true;
         _loc13_.text = Globalization.getString("PushTowerFightTuituPan.35");
         addChild(_loc13_);
         var _loc14_:Label = new Label("",TextFormatLib.format_0xffed89_14px,[FilterLib.glow_0x272727]);
         _loc14_.x = 30;
         _loc14_.y = _loc13_.y + _loc13_.height - 2;
         _loc14_.width = 395;
         _loc14_.wordWrap = true;
         _loc14_.multiline = true;
         _loc14_.text = Globalization.getString("PushTowerFightTuituPan.36");
         addChild(_loc14_);
         var _loc15_:Label = new Label("",TextFormatLib.format_0xffed89_14px,[FilterLib.glow_0x272727]);
         _loc15_.x = 30;
         _loc15_.y = _loc14_.y + _loc14_.height - 2;
         _loc15_.width = 395;
         _loc15_.wordWrap = true;
         _loc15_.multiline = true;
         _loc15_.htmlText = Globalization.getString("PushTowerFightTuituPan.37");
         addChild(_loc15_);
         var _loc16_:Label = new Label(Globalization.getString("towerfight.31"),TextFormatLib.format_0xffed89_14px,[FilterLib.glow_0x272727]);
         _loc16_.x = 30;
         _loc16_.y = _loc15_.y + _loc15_.height - 2;
         _loc16_.width = 395;
         _loc16_.wordWrap = true;
         _loc16_.multiline = true;
         _loc16_.htmlText = Globalization.getString("PushTowerFightTuituPan.38");
         addChild(_loc16_);
         var _loc17_:Label = new Label("",TextFormatLib.format_0xffed89_14px,[FilterLib.glow_0x272727]);
         _loc17_.x = 30;
         _loc17_.y = _loc16_.y + _loc16_.height - 2;
         _loc17_.width = 395;
         _loc17_.wordWrap = true;
         _loc17_.multiline = true;
         _loc17_.htmlText = Globalization.getString("PushTowerFightTuituPan.39");
         addChild(_loc17_);
         var _loc18_:Label = new Label("",TextFormatLib.format_0xffed89_14px,[FilterLib.glow_0x272727]);
         _loc18_.x = 30;
         _loc18_.y = _loc17_.y + _loc17_.height - 2;
         _loc18_.width = 395;
         _loc18_.wordWrap = true;
         _loc18_.multiline = true;
         addChild(_loc18_);
         if(this.showPushCopy())
         {
            if(this.showPushCopy())
            {
               _loc20_ = _loc1_.@add;
               _loc21_ = _loc20_.split("|");
               _loc22_ = ModelUtilities.timeStringToArray(_loc21_[0]);
               _loc18_.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.57"),_loc22_[0],_loc22_[1],_loc22_[2],_loc22_[3],_loc22_[4]);
            }
         }
         var _loc19_:Button = new Button(Globalization.getString("matchRule.1"),null,75,UIManager.getMultiUISkin("button_big"));
         _loc19_.x = 185;
         _loc19_.y = 335;
         addChild(_loc19_);
         _loc19_.addEventListener(MouseEvent.CLICK,this.onClick);
         this.isLive = false;
      }
      
      private function showPushCopy() : Boolean
      {
         var _loc1_:Array = null;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = Number(TimeManager.getInstance().getTime());
         var _loc6_:XMLList = XmlManager.getXml("tuitu").children();
         var _loc7_:* = int(_loc6_.length() - 1);
         while(_loc7_ > -1)
         {
            this.node = _loc6_[_loc7_];
            _loc1_ = String(this.node.@time).split(",");
            _loc3_ = Number(ModelUtilities.timeStringToNumber(_loc1_[1]));
            _loc2_ = Number(ModelUtilities.timeStringToNumber(_loc1_[0]));
            _loc4_ = Number(ModelUtilities.timeStringToNumber(_loc1_[2]));
            if(_loc5_ >= _loc2_ && _loc5_ <= _loc4_)
            {
               break;
            }
            _loc7_--;
         }
         if(_loc5_ >= _loc2_ && _loc5_ <= _loc4_)
         {
            return true;
         }
         return false;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.close();
      }
   }
}

