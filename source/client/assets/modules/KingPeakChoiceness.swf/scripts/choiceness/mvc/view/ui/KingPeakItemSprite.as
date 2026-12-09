package choiceness.mvc.view.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class KingPeakItemSprite extends Sprite
   {
      
      public var lbl:Label;
      
      public var txt:Label;
      
      public function KingPeakItemSprite()
      {
         super();
         this.lbl = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.lbl.x = -27;
         this.lbl.y = 8;
         this.lbl.width = 150;
         this.lbl.autoSize = "center";
         addChild(this.lbl);
         this.txt = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt.x = 120;
         this.txt.width = 243;
         this.txt.autoSize = "center";
         this.txt.y = this.lbl.y;
         addChild(this.txt);
         var _loc1_:UISkin = UIManager.getUISkin("splite_small_hor");
         _loc1_.x = -25;
         _loc1_.y = 20 + this.lbl.height;
         _loc1_.width = 389;
         addChild(_loc1_);
      }
      
      public function setData(param1:Object, param2:String) : void
      {
         var _loc3_:Array = [Globalization.getString("peakFightRank.10"),Globalization.getString("peakFightRank.11"),Globalization.getString("peakFightRank.12"),Globalization.getString("peakFightRank.13"),Globalization.getString("peakFightRank.14"),Globalization.getString("peakFightRank.15"),Globalization.getString("peakFightRank.16")];
         this.lbl.text = _loc3_[param1.stage - 1];
         var _loc4_:String = this.decRound(param2);
         this.txt.text = StringUtil.substitute(Globalization.getString("matchRule.17"),param1.uname);
      }
      
      private function decRound(param1:String) : String
      {
         var _loc2_:String = null;
         switch(int(param1))
         {
            case 2:
               _loc2_ = "1/16";
               break;
            case 3:
               _loc2_ = "1/8";
               break;
            case 4:
               _loc2_ = "1/4";
               break;
            case 5:
               _loc2_ = Globalization.getString("matchRule.20");
               break;
            case 6:
               _loc2_ = Globalization.getString("matchRule.21");
               break;
            case 9:
               _loc2_ = "1/16";
               break;
            case 10:
               _loc2_ = "1/8";
               break;
            case 11:
               _loc2_ = "1/4";
               break;
            case 12:
               _loc2_ = Globalization.getString("matchRule.20");
               break;
            case 13:
               _loc2_ = Globalization.getString("matchRule.21");
         }
         return _loc2_;
      }
   }
}

