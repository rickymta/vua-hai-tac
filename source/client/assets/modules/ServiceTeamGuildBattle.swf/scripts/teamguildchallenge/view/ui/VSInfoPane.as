package teamguildchallenge.view.ui
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   import util.createLabel;
   
   public class VSInfoPane extends UISprite
   {
      
      private var pane:ScrollPane;
      
      public function VSInfoPane(param1:Array, param2:Array)
      {
         super();
         var _loc3_:UISkin = UIManager.getUISkin("intro_bg");
         _loc3_.setSize(500,248);
         addChild(_loc3_);
         this.ceateVerLine(81);
         this.ceateVerLine(180);
         this.ceateVerLine(241);
         this.ceateVerLine(315);
         this.ceateVerLine(397);
         createLabel(Globalization.getString("guildService.17"),9,8,70,this,"center",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         createLabel(Globalization.getString("guildService.18"),84,8,96,this,"center",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         createLabel(Globalization.getString("guildService.19"),184,8,58,this,"center",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         createLabel(Globalization.getString("guildService.17"),245,8,70,this,"center",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         createLabel(Globalization.getString("guildService.18"),320,8,78,this,"center",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         createLabel(Globalization.getString("guildService.19"),400,8,96,this,"center",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.pane = new ScrollPane(486,212);
         this.pane.y = 31;
         this.pane.x = 4;
         addChild(this.pane);
         this.initPane(param1,param2);
         this.ceateLine(81);
         this.ceateLine(180);
         this.ceateLine(241);
         this.ceateLine(315);
         this.ceateLine(397);
         this.ceateLine(467);
         createLabel(Globalization.getString("guildService.29"),0,250,500,this,"center",TextFormatLib.format_0xFF0000_12px);
      }
      
      private function ceateLine(param1:int) : void
      {
         var _loc2_:UISkin = UIManager.getUISkin("split_small_ver");
         _loc2_.x = param1;
         _loc2_.y = 30;
         _loc2_.height = 211;
         addChild(_loc2_);
      }
      
      private function ceateVerLine(param1:int) : void
      {
         var _loc2_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc2_.x = param1;
         _loc2_.y = 4;
         addChild(_loc2_);
      }
      
      private function initPane(param1:Array, param2:Array) : void
      {
         var _loc4_:DetailInfoItem = null;
         if(param1 == null && param2 == null)
         {
            return;
         }
         var _loc3_:int = param1.length > param2.length ? int(param1.length) : int(param2.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = new DetailInfoItem(_loc5_ + 1,param1[_loc5_],param2[_loc5_]);
            _loc4_.y = _loc5_ * 21;
            this.pane.addToPane(_loc4_);
            _loc5_++;
         }
      }
   }
}

import game.manager.UIManager;
import mmo.ui.control.UISkin;
import mmo.ui.control.UISprite;
import util.createLabel;

class DetailInfoItem extends UISprite
{
   
   public function DetailInfoItem(param1:int, param2:Object, param3:Object)
   {
      super();
      var _loc4_:UISkin = UIManager.getUISkin("splite_small_hor");
      _loc4_.width = 464;
      _loc4_.y = 19;
      addChild(_loc4_);
      if(param2)
      {
         createLabel(param1.toString(),0,2,76,this,"center");
         createLabel(param2.uname,80,2,96,this,"center");
         createLabel(param2.fight_force,180,2,58,this,"center");
      }
      if(param3)
      {
         createLabel(param1.toString(),242,2,71,this,"center");
         createLabel(param3.uname,317,2,79,this,"center");
         createLabel(param3.fight_force,400,2,70,this,"center");
      }
   }
}
