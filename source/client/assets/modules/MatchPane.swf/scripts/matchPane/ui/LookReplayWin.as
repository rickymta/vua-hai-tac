package matchPane.ui
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   import util.createLabel;
   
   public class LookReplayWin extends PopUpWindow
   {
      
      public static const NAME:String = "LookReplayWin";
      
      private var txt_user1:Label;
      
      private var txt_user2:Label;
      
      private var txt_score:Label;
      
      private var box:UIBox;
      
      private var button:Button;
      
      public function LookReplayWin()
      {
         super(320,260);
         setTitleImageData(AssetManager.getImgData("service_battleTitle"));
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(302,180);
         pane.addChild(_loc1_);
         this.txt_user1 = createLabel("",10,14,124,pane,"right",TextFormatLib.format_0xFFB932_12px);
         this.txt_user2 = createLabel("",170,14,124,pane,"left",TextFormatLib.format_0xFFB932_12px);
         this.txt_score = createLabel("",132,14,40,pane,"center",TextFormatLib.format_0x00FF00_12px);
         _loc1_ = UIManager.getUISkin("line2");
         _loc1_.width = 286;
         _loc1_.x = 10;
         _loc1_.y = 36;
         pane.addChild(_loc1_);
         this.box = new UIBox();
         this.box.lineMaxChildrenNumber = 1;
         this.box.rowMaxChildrenNumber = 10;
         this.box.lineSpace = 6;
         this.box.y = 45;
         this.box.x = 22;
         pane.addChild(this.box);
         this.button = new Button(Globalization.guanbi,TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("button_big"));
         this.button.x = 124;
         this.button.y = 184;
         pane.addChild(this.button);
         this.button.addEventListener(MouseEvent.CLICK,this.clickHandler);
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         close();
      }
      
      private function setData(param1:Object) : void
      {
         var _loc6_:ReplayItem = null;
         this.box.clearAllChild(this.box);
         if(param1.length == 0)
         {
            return;
         }
         if(param1[0].round > 8)
         {
            param1 = param1.sort(this.sortFun);
         }
         else
         {
            param1 = param1.sortOn(["replay"]);
         }
         var _loc2_:int = int(param1.length);
         var _loc3_:Object = {
            "name":param1[0].winer.name,
            "num":0
         };
         var _loc4_:Object = {
            "name":param1[0].loser.name,
            "num":0
         };
         var _loc5_:int = 0;
         while(_loc5_ < _loc2_)
         {
            _loc6_ = new ReplayItem();
            _loc6_.setData(param1[_loc5_],_loc5_ + 1);
            if(_loc3_.name == param1[_loc5_].winer.name)
            {
               _loc3_.num += 1;
            }
            else
            {
               _loc4_.num += 1;
            }
            this.box.addChild(_loc6_);
            _loc5_++;
         }
         if(_loc3_.num > _loc4_.num)
         {
            this.txt_score.text = _loc3_.num + "  :  " + _loc4_.num;
            this.txt_user1.text = _loc3_.name;
            this.txt_user2.text = _loc4_.name;
         }
         else
         {
            this.txt_score.text = _loc4_.num + "  :  " + _loc3_.num;
            this.txt_user1.text = _loc4_.name;
            this.txt_user2.text = _loc3_.name;
         }
      }
      
      private function sortFun(param1:Object, param2:Object) : Number
      {
         var _loc3_:int = int(param1.replay.substr(4));
         var _loc4_:int = int(param2.replay.substr(4));
         if(_loc3_ > _loc4_)
         {
            return 1;
         }
         if(_loc3_ == _loc4_)
         {
            return 0;
         }
         return -1;
      }
      
      override public function show(param1:Object) : void
      {
         var _loc3_:String = null;
         var _loc4_:Object = null;
         super.show(param1);
         var _loc2_:int = 0;
         for(_loc3_ in param1)
         {
            _loc4_ = param1[_loc3_];
            if(MainData.getInstance().userData.uid == _loc4_.winer.uid)
            {
               _loc2_++;
            }
         }
         this.txt_score.text = "0  :  0";
         if(_loc2_ > 2)
         {
            this.txt_user1.text = MainData.getInstance().userData.uname;
            if(MainData.getInstance().userData.uid == param1[0].loser.uid)
            {
               this.txt_user2.text = param1[0].winer.name;
            }
            else
            {
               this.txt_user2.text = param1[0].loser.name;
            }
         }
         this.setData(param1);
      }
      
      private function getReplayInfos(param1:Object, param2:String, param3:String, param4:Array) : void
      {
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         for(_loc5_ in param1)
         {
            _loc6_ = param1[_loc5_].winer.uid + "_" + param1[_loc5_].winer.server_id;
            _loc7_ = param1[_loc5_].loser.uid + "_" + param1[_loc5_].loser.server_id;
            if(param2 == _loc6_ && param3 == _loc7_ || param3 == _loc6_ && param2 == _loc7_)
            {
               param4.push(param1[_loc5_]);
            }
         }
      }
   }
}

import flash.display.Sprite;
import flash.events.TextEvent;
import game.manager.UIManager;
import game.mvc.AppFacade;
import game.mvc.NoticeConst;
import mmo.ext.font.TextFormatLib;
import mmo.ui.control.UISkin;
import mmo.ui.control.label.Label;
import util.Globalization;
import util.createLabel;

class ReplayItem extends Sprite
{
   
   private var txt_name:Label;
   
   private var _replay:String;
   
   public var txt_see:Label;
   
   public function ReplayItem()
   {
      super();
      this.txt_name = createLabel("",66,0,0,this);
      var _loc1_:Label = createLabel(Globalization.getString("ServiceChallenge.18"),182,0,0,this,"left",TextFormatLib.format_0x00FF00_12px);
      this.txt_see = createLabel("",228,0,0,this,"left",TextFormatLib.format_0xFFB932_14px);
      this.txt_see.htmlText = "<a href=\'event:replay\'><b><u>" + Globalization.getString("Gl.106") + "</u></b></a>";
      this.txt_see.addEventListener(TextEvent.LINK,this.onLinkHandler);
   }
   
   private function onLinkHandler(param1:TextEvent) : void
   {
      AppFacade.instance.sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,this._replay);
   }
   
   public function setData(param1:Object, param2:int) : void
   {
      this.txt_name.text = param1.winer.name;
      this._replay = param1.replay;
      var _loc3_:UISkin = UIManager.getUISkin("service_part" + param2);
      addChild(_loc3_);
   }
}
