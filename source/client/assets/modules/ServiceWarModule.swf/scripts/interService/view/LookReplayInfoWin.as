package interService.view
{
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import interService.proxy.UserFightInfo;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   import util.createLabel;
   
   public class LookReplayInfoWin extends PopUpWindow
   {
      
      public static const NAME:String = "interService.view.LookReplayInfoWin";
      
      private var txt_user1:Label;
      
      private var txt_user2:Label;
      
      private var txt_score:Label;
      
      private var box:UIBox;
      
      private var button:Button;
      
      public function LookReplayInfoWin()
      {
         super(320,260);
         setTitleImageData(AssetManager.getImgData("service_battleTitle"));
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(302,180);
         pane.addChild(_loc1_);
         this.txt_user1 = createLabel("",5,14,124,pane,"right",TextFormatLib.format_0xFFB932_12px);
         this.txt_user2 = createLabel("",175,14,124,pane,"left",TextFormatLib.format_0xFFB932_12px);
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
      
      private function setData(param1:Array) : void
      {
         var _loc8_:ReplayItem = null;
         this.box.clearAllChild(this.box);
         if(param1.length == 0)
         {
            return;
         }
         if(String(param1[0].replay).indexOf("KFZ_") != -1)
         {
            param1 = this.sortOn(param1.slice());
         }
         else
         {
            param1 = param1.sortOn(["replay"]);
         }
         var _loc2_:int = int(param1.length);
         var _loc3_:Object = param1[_loc2_ - 1].winer;
         var _loc4_:Object = param1[_loc2_ - 1].loser;
         var _loc5_:Object = {
            "name":_loc3_.name,
            "num":0,
            "server_id":_loc3_.server_id,
            "uid":_loc3_.uid
         };
         var _loc6_:Object = {
            "name":_loc4_.name,
            "num":0,
            "server_id":_loc4_.server_id,
            "uid":_loc4_.uid
         };
         var _loc7_:int = 0;
         while(_loc7_ < _loc2_)
         {
            _loc8_ = new ReplayItem();
            _loc8_.setData(param1[_loc7_],_loc7_ + 1);
            if(_loc5_.uid == param1[_loc7_].winer.uid && _loc5_.server_id == param1[_loc7_].winer.server_id)
            {
               _loc5_.num += 1;
            }
            else
            {
               _loc6_.num += 1;
            }
            this.box.addChild(_loc8_);
            _loc7_++;
         }
         if(_loc5_.num > _loc6_.num)
         {
            this.txt_score.text = _loc5_.num + "  :  " + _loc6_.num;
            this.txt_user1.text = _loc5_.name;
            this.txt_user2.text = _loc6_.name;
         }
         else
         {
            this.txt_score.text = _loc6_.num + "  :  " + _loc5_.num;
            this.txt_user1.text = _loc6_.name;
            this.txt_user2.text = _loc5_.name;
         }
      }
      
      private function sortOn(param1:Array) : Array
      {
         var _loc4_:* = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Object = null;
         var _loc2_:int = int(param1.length);
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = int(_loc2_ - 1);
            while(_loc4_ > _loc3_)
            {
               _loc5_ = int(String(param1[_loc4_ - 1].replay).substring(4));
               _loc6_ = int(String(param1[_loc4_].replay).substring(4));
               if(_loc5_ > _loc6_)
               {
                  _loc7_ = param1[_loc4_ - 1];
                  param1[_loc4_ - 1] = param1[_loc4_];
                  param1[_loc4_] = _loc7_;
               }
               _loc4_--;
            }
            _loc3_++;
         }
         return param1;
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         var _loc2_:UserFightInfo = param1[0];
         var _loc3_:UserFightInfo = param1[1];
         var _loc4_:String = _loc2_.uid + "_" + _loc2_.server_id;
         var _loc5_:String = _loc3_.uid + "_" + _loc3_.server_id;
         var _loc6_:Array = [];
         this.getReplayInfos(_loc2_.replay,_loc4_,_loc5_,_loc6_);
         this.getReplayInfos(_loc3_.replay,_loc4_,_loc5_,_loc6_);
         this.txt_score.text = "0  :  0";
         this.txt_user1.text = _loc2_.uname;
         this.txt_user2.text = _loc3_.uname;
         this.setData(_loc6_);
      }
      
      private function getReplayInfos(param1:Object, param2:String, param3:String, param4:Array) : void
      {
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         for(_loc5_ in param1)
         {
            _loc6_ = param1[_loc5_].winer.uid + "_" + this.parseServerID(param1[_loc5_].winer.server_id);
            _loc7_ = param1[_loc5_].loser.uid + "_" + this.parseServerID(param1[_loc5_].loser.server_id);
            if(param2 == _loc6_ && param3 == _loc7_ || param3 == _loc6_ && param2 == _loc7_)
            {
               param4.push(param1[_loc5_]);
            }
         }
      }
      
      private function parseServerID(param1:String) : int
      {
         if(param1.indexOf("_") != -1)
         {
            return int(param1.split("_")[1]);
         }
         return int(param1);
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
