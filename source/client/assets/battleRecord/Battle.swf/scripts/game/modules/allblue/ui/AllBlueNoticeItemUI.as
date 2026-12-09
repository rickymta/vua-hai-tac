package game.modules.allblue.ui
{
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.MenuInfo;
   import game.modules.allblue.dataVO.SubordinateFishData;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.user.UserBaseInfoGroup;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.menu.Menu;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class AllBlueNoticeItemUI extends UISprite
   {
      
      private var _breedTimeLable:Label;
      
      private var _fishInfoLabel:Label;
      
      private var _uid:uint;
      
      private var _breedDate:Date;
      
      private var _lineEvent:TextEvent;
      
      public function AllBlueNoticeItemUI()
      {
         super();
         this._breedTimeLable = new Label("",TextFormatLib.format_0xffb932_12px);
         this.addChild(this._breedTimeLable);
         this._fishInfoLabel = new Label("",TextFormatLib.format_0xffb932_12px);
         this._fishInfoLabel.y = 21;
         this.addChild(this._fishInfoLabel);
         var _loc1_:UISkin = UIManager.getUISkin("split_line2");
         _loc1_.width = 380;
         _loc1_.y = 42;
         this.addChild(_loc1_);
         this._breedDate = new Date();
      }
      
      private function setDateFormat(param1:Number) : String
      {
         return String(param1).length < 2 ? "0" + param1 : String(param1);
      }
      
      private function onShowInfo(param1:TextEvent) : void
      {
         if(param1.text == "showInfo")
         {
            this._lineEvent = param1;
         }
      }
      
      private function onClickName(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         var _loc3_:uint = 0;
         if(this._lineEvent)
         {
            this._lineEvent = null;
            _loc2_ = this._fishInfoLabel.localToGlobal(new Point(param1.localX,param1.localY));
            _loc3_ = uint(MainData.getInstance().userData.uid);
            if(_loc3_ != this._uid)
            {
               if(_loc3_ != MainData.getInstance().groupData.roleModle.hid)
               {
                  Menu.hide();
                  MenuInfo.show(_loc2_.x,_loc2_.y,this._uid,[1,2,3,4]);
               }
            }
         }
      }
      
      public function setNoticeFishData(param1:SubordinateFishData) : void
      {
         var _loc4_:String = null;
         if(param1 == null)
         {
            return;
         }
         this._uid = param1.subordinateUid;
         this._breedDate.time = param1.breedTime * 1000;
         var _loc2_:String = this._breedDate.fullYear + "/" + this.setDateFormat(this._breedDate.month + 1) + "/" + this.setDateFormat(this._breedDate.date) + "   " + this.setDateFormat(this._breedDate.hours) + ":" + this.setDateFormat(this._breedDate.minutes) + ":" + this.setDateFormat(this._breedDate.seconds);
         this._breedTimeLable.text = _loc2_;
         UserBaseInfoGroup.instance.addUserBaseInfo(int(param1.subordinateUid),param1.subordinateName);
         var _loc3_:String = HTMLForTextField.getHerfTag(param1.subordinateName,"event:showInfo");
         _loc3_ = "<font color=\'#00ff00\'>" + HTMLForTextField.getUnderlineTag(_loc3_) + "</font>";
         if(param1.breedFishId != 0)
         {
            _loc4_ = MessageReceive.getItemColorName(param1.breedFishId);
         }
         this._fishInfoLabel.htmlText = StringUtil.substitute(Globalization.getString("allBlueFish.93"),_loc3_,_loc4_);
         this._fishInfoLabel.addEventListener(TextEvent.LINK,this.onShowInfo);
         this._fishInfoLabel.addEventListener(MouseEvent.CLICK,this.onClickName);
      }
   }
}

