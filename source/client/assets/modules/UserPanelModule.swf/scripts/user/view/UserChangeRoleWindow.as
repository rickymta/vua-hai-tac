package user.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.data.user.RolesManager;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.GlobalDataManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.town.view.HeroAvatar;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.comboBox.ComboBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ComboBoxEvent;
   import mx.utils.StringUtil;
   import user.mediator.UserChangeRoleMediator;
   import util.Globalization;
   
   public class UserChangeRoleWindow extends PopUpWindow
   {
      
      private var userIcon:HeroAvatar;
      
      private var nextUserIcon:HeroAvatar;
      
      private var comBox:ComboBox;
      
      public var index:int = 0;
      
      private var proLbl:Label;
      
      private var proNameLbl:Label;
      
      private var proCostLbl:Label;
      
      public var startChangeBtn:Button;
      
      public var noChangeBtn:Button;
      
      public var hasItem:int;
      
      public function UserChangeRoleWindow()
      {
         super(425,365);
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 12;
         _loc1_.y = 30;
         _loc1_.setSize(400,320);
         addChild(_loc1_);
         var _loc2_:Label = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 20;
         _loc2_.y = 36;
         _loc2_.htmlText = Globalization.getString("changeRoleWord.7");
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("changeRoleWord.8"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 20;
         _loc3_.y = 56;
         addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("text_bg_4");
         _loc4_.setSize(385,180);
         _loc4_.x = 18;
         _loc4_.y = 80;
         addChild(_loc4_);
         if(this.userIcon)
         {
            this.removeChild(this.userIcon);
         }
         this.userIcon = new HeroAvatar();
         this.userIcon.x = 85;
         this.userIcon.y = 217;
         addChild(this.userIcon);
         var _loc5_:int = int(GlobalDataManager.instance.heroInfo.roleTemplateID);
         var _loc6_:int = int(MainData.getInstance().userData.utid);
         this.userIcon.init(RolesManager.instance.getRolesImgIDByID(_loc6_),"",[],_loc5_);
         var _loc7_:UISkin = UIManager.getUISkin("arrow");
         _loc7_.x = 190;
         _loc7_.y = 145;
         addChild(_loc7_);
         if(this.nextUserIcon)
         {
            this.removeChild(this.nextUserIcon);
         }
         this.nextUserIcon = new HeroAvatar();
         this.nextUserIcon.x = 310;
         this.nextUserIcon.y = 217;
         addChild(this.nextUserIcon);
         this.nextUserIcon.init(RolesManager.instance.getRolesImgIDByID(1),"",[],1);
         var _loc8_:Label = new Label(Globalization.getString("changeRoleWord.9"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc8_.x = 70;
         _loc8_.y = 270;
         addChild(_loc8_);
         this.comBox = new ComboBox(75);
         this.comBox.x = 230;
         this.comBox.y = 270;
         addChild(this.comBox);
         this.comBox.selectedIndex = 0;
         this.index = 1;
         this.comBox.addEventListener(ComboBoxEvent.Item_Selected,this.selHandler);
         this.setSelectorView(MainData.getInstance().userData.utid);
         this.proLbl = new Label(Globalization.getString("changeRoleWord.10"),TextFormatLib.format_0xFFB932_12px);
         this.proLbl.x = 100;
         this.proLbl.y = 290;
         addChild(this.proLbl);
         this.proNameLbl = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.proNameLbl.x = 160;
         this.proNameLbl.y = 290;
         addChild(this.proNameLbl);
         this.proCostLbl = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.proCostLbl.x = 220;
         this.proCostLbl.y = 290;
         addChild(this.proCostLbl);
         this.startChangeBtn = new Button(Globalization.getString("changeRoleWord.11"),TextFormatLib.format_0xFFB932_12px_songti,75,UIManager.getMultiUISkin("button_big"));
         this.startChangeBtn.x = 84;
         this.startChangeBtn.y = 313;
         addChild(this.startChangeBtn);
         this.startChangeBtn.addEventListener(MouseEvent.CLICK,this.startChangeHandler);
         this.noChangeBtn = new Button(Globalization.getString("changeRoleWord.12"),TextFormatLib.format_0xFFB932_12px_songti,75,UIManager.getMultiUISkin("button_big"));
         this.noChangeBtn.x = 244;
         this.noChangeBtn.y = 313;
         addChild(this.noChangeBtn);
         this.noChangeBtn.addEventListener(MouseEvent.CLICK,this.noChangeHandler);
         AppFacade.instance.registerMediator(new UserChangeRoleMediator(this));
      }
      
      public function setSelectorView(param1:int) : void
      {
         var _loc5_:Object = null;
         var _loc2_:Array = [Globalization.getString("changeRoleWord.17"),Globalization.getString("changeRoleWord.18"),Globalization.getString("changeRoleWord.19"),Globalization.getString("changeRoleWord.20"),Globalization.getString("changeRoleWord.21"),Globalization.getString("changeRoleWord.22")];
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc5_ = {};
            if(this.setRole(_loc2_[_loc4_]) != param1)
            {
               _loc5_.lbl = _loc2_[_loc4_];
               _loc3_.push(_loc5_);
            }
            _loc4_++;
         }
         this.comBox.bind(_loc3_);
      }
      
      public function setRole(param1:String) : int
      {
         var _loc2_:int = 0;
         switch(param1)
         {
            case Globalization.getString("changeRoleWord.17"):
               _loc2_ = 1;
               break;
            case Globalization.getString("changeRoleWord.18"):
               _loc2_ = 2;
               break;
            case Globalization.getString("changeRoleWord.19"):
               _loc2_ = 3;
               break;
            case Globalization.getString("changeRoleWord.20"):
               _loc2_ = 4;
               break;
            case Globalization.getString("changeRoleWord.21"):
               _loc2_ = 5;
               break;
            case Globalization.getString("changeRoleWord.22"):
               _loc2_ = 6;
         }
         return _loc2_;
      }
      
      private function startChangeHandler(param1:MouseEvent) : void
      {
         var _loc2_:XML = XmlManager.roleChange.elements()[0];
         var _loc3_:int = int(_loc2_.@need_vip);
         var _loc4_:int = int(_loc2_.@need_level);
         var _loc5_:Array = String(_loc2_.@need_item).split("|");
         if(MainData.getInstance().groupData.roleModle.level < _loc4_)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("changeRoleWord.16"),_loc4_),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(MainData.getInstance().userData.vip < _loc3_)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("changeRoleWord.15"),_loc3_),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(this.hasItem < _loc5_[1])
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("changeRoleWord.14"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc6_:int = int(MainData.getInstance().serviceChallengeData.id);
         var _loc7_:String = ServiceChallengeState.getQualifierProcessState(_loc6_);
         var _loc8_:String = ServiceChallengeState.getWhichChallengeState(_loc6_);
         if(_loc8_ == ServiceChallengeState.STATE_CROSSSERVICE)
         {
            if(_loc7_ == ServiceChallengeState.STATE_1)
            {
               this.showTips(Globalization.getString("changeRoleWord.13"),TextFormatLib.format_0xFF0000_14px);
               return;
            }
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_USERROLE_CHANGE,this.index);
      }
      
      private function showTips(param1:String, param2:TextFormat) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":param1,
            "textFormat":param2
         });
      }
      
      private function noChangeHandler(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function show(param1:Object) : void
      {
         var _loc2_:XML = XmlManager.roleChange.elements()[0];
         var _loc3_:int = int(_loc2_.@need_vip);
         var _loc4_:int = int(_loc2_.@need_level);
         var _loc5_:Array = String(_loc2_.@need_item).split("|");
         var _loc6_:IBasicInterface = ItemManager.getInstance().getItemTemplate(_loc5_[0]);
         this.hasItem = MainData.getInstance().bagData.userBag.numItems(_loc5_[0]);
         this.proNameLbl.text = "[" + _loc6_.name + "]";
         this.proCostLbl.text = "(" + this.hasItem + "/" + _loc5_[1] + ")";
         if(this.hasItem < _loc5_[1])
         {
            this.proCostLbl.textColor = 16711680;
         }
         else
         {
            this.proCostLbl.textColor = 65280;
         }
      }
      
      private function selHandler(param1:Event) : void
      {
         var _loc2_:ComboBox = param1.target as ComboBox;
         this.index = this.setRole(_loc2_.selectedData.lbl);
         if(this.nextUserIcon)
         {
            this.removeChild(this.nextUserIcon);
         }
         this.nextUserIcon = new HeroAvatar();
         this.nextUserIcon.x = 310;
         this.nextUserIcon.y = 217;
         addChild(this.nextUserIcon);
         this.nextUserIcon.init(RolesManager.instance.getRolesImgIDByID(this.index),"",[],this.index);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(UserChangeRoleMediator.NAME);
      }
   }
}

