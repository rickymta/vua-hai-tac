package teamguildchallenge.view.ui
{
   import flash.events.TextEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   import util.createLabel;
   
   public class FightResultInfoPane extends UISprite
   {
      
      public function FightResultInfoPane(param1:Boolean, param2:Array)
      {
         var _loc7_:FightResultInfoItem = null;
         super();
         var _loc3_:UISkin = UIManager.getUISkin("intro_small_bg");
         _loc3_.setSize(500,248);
         addChild(_loc3_);
         _loc3_ = UIManager.getUISkin("split_vertical_short");
         _loc3_.x = 81;
         _loc3_.y = 4;
         addChild(_loc3_);
         _loc3_ = UIManager.getUISkin("split_vertical_short");
         _loc3_.x = 399;
         _loc3_.y = 4;
         addChild(_loc3_);
         createLabel(Globalization.getString("guildService.14"),9,8,70,this,"center",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         createLabel(Globalization.getString("guildService.15"),86,8,310,this,"center",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         createLabel(Globalization.getString("guildService.16"),400,8,93,this,"center",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         var _loc4_:ScrollPane = new ScrollPane(486,212);
         _loc4_.y = 31;
         _loc4_.x = 4;
         addChild(_loc4_);
         var _loc5_:UIBox = new UIBox();
         _loc5_.lineMaxChildrenNumber = 1;
         _loc5_.lineSpace = 3;
         _loc4_.addToPane(_loc5_);
         var _loc6_:int = int(param2.length);
         var _loc8_:int = 0;
         while(_loc8_ < _loc6_)
         {
            _loc7_ = new FightResultInfoItem(_loc8_ + 1,param1,param2[_loc8_]);
            _loc7_.y = _loc8_ * 21;
            _loc7_.addEventListener(TextEvent.LINK,this.onLink);
            _loc4_.addToPane(_loc7_);
            _loc8_++;
         }
         _loc3_ = UIManager.getUISkin("split_small_ver");
         _loc3_.x = 81;
         _loc3_.y = 30;
         _loc3_.height = 212;
         addChild(_loc3_);
         _loc3_ = UIManager.getUISkin("split_small_ver");
         _loc3_.x = 397;
         _loc3_.y = 30;
         _loc3_.height = 212;
         addChild(_loc3_);
         _loc3_ = UIManager.getUISkin("split_small_ver");
         _loc3_.x = 467;
         _loc3_.y = 30;
         _loc3_.height = 212;
         addChild(_loc3_);
      }
      
      private function onLink(param1:TextEvent) : void
      {
         param1.stopImmediatePropagation();
         AppFacade.instance.sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,param1.text);
      }
   }
}

import game.manager.UIManager;
import mmo.ext.font.TextFormatLib;
import mmo.ui.control.UISkin;
import mmo.ui.control.UISprite;
import mmo.ui.control.label.Label;
import mx.utils.StringUtil;
import util.Globalization;
import util.createLabel;

class FightResultInfoItem extends UISprite
{
   
   public function FightResultInfoItem(param1:int, param2:Boolean, param3:Object)
   {
      super();
      var _loc4_:UISkin = UIManager.getUISkin("splite_small_hor");
      _loc4_.width = 464;
      _loc4_.y = 19;
      addChild(_loc4_);
      createLabel(StringUtil.substitute(Globalization.getString("guildService.12"),param1),0,2,70,this,"center");
      var _loc5_:Number = 180;
      var _loc6_:Number = 366;
      if(param3.attacker == 1 && param2 || param3.attacker == 2 && !param2)
      {
         createLabel(param3.attacker_uname,80,2,0,this);
         createLabel(param3.defender_uname,276,2,0,this);
      }
      else
      {
         createLabel(param3.defender_uname,80,2,0,this);
         createLabel(param3.attacker_uname,276,2,0,this);
         _loc5_ = 366;
         _loc6_ = 180;
      }
      if(param3.win)
      {
         createLabel(Globalization.getString("guildService.3"),_loc5_,2,0,this,"left",TextFormatLib.format_0x00FF00_12px);
         createLabel(Globalization.getString("guildService.4"),_loc6_,2,0,this,"left",TextFormatLib.format_0xFF0000_12px);
      }
      else
      {
         createLabel(Globalization.getString("guildService.3"),_loc6_,2,0,this,"left",TextFormatLib.format_0x00FF00_12px);
         createLabel(Globalization.getString("guildService.4"),_loc5_,2,0,this,"left",TextFormatLib.format_0xFF0000_12px);
      }
      createLabel("VS",230,3,0,this,"left",TextFormatLib.format_0xFFED89_12px);
      var _loc7_:Label = createLabel("",396,2,70,this,"center");
      _loc7_.htmlText = StringUtil.substitute(Globalization.getString("guildService.5"),param3.brid);
   }
}
