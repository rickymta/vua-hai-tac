package team.ui
{
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.MenuInfo;
   import game.modules.user.UserBaseInfoGroup;
   import game.mvc.AppFacade;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.facade.Facade;
   import team.events.TeamEvent;
   import team.mediator.TeamMopupMediator;
   import team.proxy.MemberModel;
   
   public class TeamMopupWindow extends PopUpWindow
   {
      
      private static var n:int;
      
      private var iconItemId1:String;
      
      private var iconItemId2:String;
      
      private var itemArr:Array;
      
      public var ui:TeamMopupUI = null;
      
      private var linkEvent:TextEvent;
      
      private const showCount:uint = 4;
      
      public function TeamMopupWindow()
      {
         super(540,395);
         this.isLive = false;
         this.initUI();
         this.setTitleImageData(UIManager.getUISkin("title_team").bitmapData);
         Facade.getInstance().registerMediator(new TeamMopupMediator(this));
      }
      
      public function resetUI() : void
      {
      }
      
      private function initUI() : void
      {
         var _loc1_:CtrlMember = null;
         this.ui = new TeamMopupUI();
         addChild(this.ui);
         this.ui.x = 10;
         this.ui.y = 10;
         for each(_loc1_ in this.ui.ctrlMembers)
         {
            _loc1_.btnUp.addEventListener(MouseEvent.CLICK,this.onUpClick);
            _loc1_.btnDown.addEventListener(MouseEvent.CLICK,this.onDownClick);
            _loc1_.lblName.addEventListener(TextEvent.LINK,this.onLink);
            _loc1_.lblName.addEventListener(MouseEvent.CLICK,this.onMemberNameClick);
         }
      }
      
      private function onMemberNameClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         if(this.linkEvent)
         {
            _loc2_ = int(this.linkEvent.text);
            _loc3_ = (param1.currentTarget as Label).htmlText;
            _loc3_ = _loc3_.replace(/<[^>]+>/gi,"");
            UserBaseInfoGroup.instance.addUserBaseInfo(_loc2_,_loc3_);
            MenuInfo.show(this.stage.mouseX,this.stage.mouseY,_loc2_);
            this.linkEvent = null;
         }
      }
      
      private function onLink(param1:TextEvent) : void
      {
         this.linkEvent = param1;
      }
      
      private function onDownClick(param1:MouseEvent) : void
      {
         var _loc2_:CtrlMember = (param1.target as Button).parent as CtrlMember;
         dispatchEvent(new TeamEvent(TeamEvent.MEMBER_ORDER_CHANGE,-1,false,-1,_loc2_.order,_loc2_.order + 1));
      }
      
      private function onUpClick(param1:MouseEvent) : void
      {
         var _loc2_:CtrlMember = (param1.target as Button).parent as CtrlMember;
         dispatchEvent(new TeamEvent(TeamEvent.MEMBER_ORDER_CHANGE,-1,false,-1,_loc2_.order,_loc2_.order - 1));
      }
      
      private function getPageCount(param1:uint) : uint
      {
         if(param1 == 0)
         {
            return 1;
         }
         var _loc2_:int = int(param1 / this.showCount);
         return param1 % this.showCount == 0 ? uint(_loc2_) : uint(_loc2_ + 1);
      }
      
      public function setMemberList(param1:Vector.<MemberModel>, param2:Boolean = false, param3:Boolean = true) : void
      {
         var _loc5_:CtrlMember = null;
         var _loc4_:int = int(this.ui.ctrlMembers.length);
         var _loc6_:int = 1;
         while(_loc6_ < _loc4_)
         {
            _loc5_ = this.ui.ctrlMembers[_loc6_];
            _loc5_.visible = false;
            _loc5_.btnDown.visible = this.ui.ctrlMembers[_loc6_].btnUp.visible = true;
            _loc6_++;
         }
         var _loc7_:int = int(param1.length);
         this.ui.lblTempMemberNum.text = _loc7_.toString();
         _loc6_ = 1;
         while(_loc6_ < _loc7_)
         {
            _loc5_ = this.ui.ctrlMembers[_loc6_];
            if(!param2)
            {
               _loc5_.btnDown.visible = _loc5_.btnUp.visible = _loc5_.btnKick.visible = false;
            }
            else
            {
               _loc5_.btnDown.visible = _loc5_.btnUp.visible = true;
               _loc5_.btnKick.visible = param3;
            }
            if(_loc6_ == _loc7_ - 1)
            {
               _loc5_.btnDown.visible = false;
            }
            if(_loc6_ == 1)
            {
               _loc5_.btnUp.visible = false;
            }
            _loc5_.lblLevel.text = "Lv." + param1[_loc6_].level.toString();
            _loc5_.fightforce.text = param1[_loc6_].fightforce.toString();
            _loc5_.uid = param1[_loc6_].uid;
            if(_loc5_.uid == MainData.getInstance().userData.uid)
            {
               _loc5_.lblName.htmlText = param1[_loc6_].uname;
            }
            else
            {
               _loc5_.lblName.htmlText = StringUtil.substitute("<a href=\'event:{0}\'>{1}</a>",param1[_loc6_].uid,param1[_loc6_].uname);
            }
            if(param1[_loc6_].sex == 1)
            {
               _loc5_.showBoy();
            }
            else
            {
               _loc5_.showGirl();
            }
            _loc5_.visible = true;
            _loc6_++;
         }
         if(_loc7_ == 2)
         {
            _loc5_.btnDown.visible = _loc5_.btnUp.visible = false;
         }
      }
      
      public function changeMember(param1:uint, param2:uint) : void
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc7_:uint = 0;
         var _loc8_:CtrlMember = this.ui.ctrlMembers[param1];
         var _loc9_:CtrlMember = this.ui.ctrlMembers[param2];
         _loc4_ = _loc8_.lblLevel.text;
         _loc5_ = _loc8_.fightforce.text;
         _loc3_ = _loc8_.lblName.text;
         _loc6_ = _loc8_.uid;
         _loc7_ = _loc8_.headIcoState;
         _loc8_.lblLevel.text = _loc9_.lblLevel.text;
         _loc8_.lblName.text = _loc9_.lblName.text;
         _loc8_.fightforce.text = _loc9_.fightforce.text;
         _loc8_.uid = _loc9_.uid;
         _loc8_.showHeadIcoByState(_loc9_.headIcoState);
         _loc9_.lblLevel.text = _loc4_;
         _loc9_.lblName.text = _loc3_;
         _loc9_.fightforce.text = _loc5_;
         _loc9_.uid = _loc6_;
         _loc9_.showHeadIcoByState(_loc7_);
      }
      
      override public function close() : void
      {
         dispatchEvent(new TeamEvent(TeamEvent.LEAVE));
         super.close();
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(TeamMopupMediator.NAME);
         super.dispose();
      }
   }
}

