package teamguildchallenge.view
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.TextEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class GuildsFightVSInfoWinItem extends ItemRender
   {
      
      private var records:Array;
      
      private var indexParent:Sprite;
      
      private var finalResult:Label;
      
      public function GuildsFightVSInfoWinItem()
      {
         var _loc1_:DisplayObject = null;
         var _loc2_:Object = null;
         var _loc4_:int = 0;
         super();
         addChild(_loc1_ = UIManager.getUISkin("bg_hero_normal"));
         _loc1_.x = 0;
         _loc1_.y = 0;
         (_loc1_ as UISkin).setSize(360,120);
         addChild(this.indexParent = new Sprite());
         this.indexParent.x = 150;
         this.indexParent.y = 5;
         this.records = [];
         var _loc3_:int = 0;
         while(_loc3_ < 3)
         {
            _loc2_ = {};
            _loc4_ = _loc3_ * 20 + 30;
            addChild(_loc1_ = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_12px));
            _loc1_.x = 20;
            _loc1_.y = _loc4_;
            _loc2_.fighters = _loc1_;
            addChild(_loc1_ = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_12px));
            _loc1_.x = 250;
            _loc1_.y = _loc4_;
            _loc2_.result = _loc1_;
            addChild(_loc1_ = new Label("",TextFormatLib.format_0x00FF00_12px));
            _loc1_.x = 300;
            _loc1_.y = _loc4_;
            (_loc1_ as Label).addEventListener(TextEvent.LINK,this.onLink);
            _loc2_.btn = _loc1_;
            this.records.push(_loc2_);
            _loc3_++;
         }
         addChild(this.finalResult = new Label("",TextFormatLib.format_0x0003E9_14px));
         this.finalResult.x = 150;
         this.finalResult.y = 90;
      }
      
      protected function onLink(param1:TextEvent) : void
      {
         var _loc2_:String = param1.text.replace("event:","");
         AppFacade.instance.sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,_loc2_);
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:Object = null;
         var _loc9_:Object = null;
         super.setData(param1,param2);
         var _loc3_:Array = ["TeamChallengeIcon12","TeamChallengeIcon13","TeamChallengeIcon14","TeamChallengeIcon15","TeamChallengeIcon16"];
         while(this.indexParent.numChildren != 0)
         {
            this.indexParent.removeChildAt(0);
         }
         this.indexParent.addChild(UIManager.getUISkin(_loc3_[param1.index - 1]));
         var _loc4_:* = 0;
         var _loc5_:int = 0;
         if(param1.records)
         {
            for each(_loc8_ in param1.records)
            {
               _loc9_ = this.records[_loc4_++];
               if(_loc8_.success)
               {
                  _loc5_++;
               }
               _loc6_ = _loc8_.team1Name;
               _loc7_ = _loc8_.team2Name;
               (_loc9_.fighters as Label).htmlText = StringUtil.substitute(Globalization.getString("TeamChallengeModule.1"),_loc8_.team1,_loc8_.team2);
               (_loc9_.result as Label).text = _loc8_.success ? Globalization.getString("TeamChallengeModule.2") : Globalization.getString("TeamChallengeModule.3");
               (_loc9_.result as Label).textColor = _loc8_.success ? 65280 : 16711680;
               (_loc9_.btn as Label).htmlText = StringUtil.substitute(Globalization.getString("TeamChallengeModule.4"),_loc8_.brid);
            }
            if(_loc5_ > 1)
            {
               this.finalResult.htmlText = StringUtil.substitute(Globalization.getString("TeamChallengeModule.7"),_loc6_);
            }
            else
            {
               this.finalResult.htmlText = StringUtil.substitute(Globalization.getString("TeamChallengeModule.7"),_loc7_);
            }
         }
      }
   }
}

