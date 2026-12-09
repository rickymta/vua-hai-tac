package union.view
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.menu.Menu;
   import mmo.ui.control.page.PageNavigatorEnhance;
   import mmo.ui.event.ListEvent;
   import union.view.component.RequistionItem;
   import union.view.component.UnionMenuType;
   import util.Globalization;
   
   public class RequisitionView extends UISprite
   {
      
      public var pageNavigator:PageNavigatorEnhance;
      
      private var playerNameTF:Label;
      
      private var lvlTF:Label;
      
      private var contributionTF:Label;
      
      private var contriRankTF:Label;
      
      private var jobTF:Label;
      
      private var placeTF:Label;
      
      private var maxPagePlayer:int = 15;
      
      private var requestPlayerList:Array;
      
      private var selectedItem:RequistionItem;
      
      public function RequisitionView()
      {
         var _loc14_:UISkin = null;
         var _loc15_:RequistionItem = null;
         super();
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.width = 650;
         _loc1_.height = 400;
         _loc1_.x = 8;
         _loc1_.y = 8;
         this.addChild(_loc1_);
         this.pageNavigator = new PageNavigatorEnhance();
         this.pageNavigator.x = 280;
         this.pageNavigator.y = 413;
         this.pageNavigator.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChangeHandler);
         addChild(this.pageNavigator);
         var _loc2_:Label = new Label(Globalization.shenqingzhe,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 50;
         _loc2_.y = 20;
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.dengji,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 170;
         _loc3_.y = 20;
         addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.gongxianzhi,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 280;
         _loc4_.y = 20;
         addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.vipdengji,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 420;
         _loc5_.y = 20;
         addChild(_loc5_);
         var _loc6_:Label = new Label(Globalization.dangqianzhuangtai,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc6_.x = 550;
         _loc6_.y = 20;
         addChild(_loc6_);
         this.requestPlayerList = [];
         var _loc7_:int = 30;
         var _loc8_:int = 40;
         var _loc9_:int = 0;
         while(_loc9_ < this.maxPagePlayer)
         {
            _loc14_ = UIManager.getUISkin("text_bg");
            _loc14_.x = _loc7_;
            _loc14_.y = _loc8_;
            _loc14_.width = 610;
            this.addChild(_loc14_);
            _loc15_ = new RequistionItem();
            _loc15_.x = _loc7_;
            _loc15_.y = _loc8_;
            _loc8_ += 24;
            addChild(_loc15_);
            this.requestPlayerList.push(_loc15_);
            _loc15_.visible = false;
            _loc9_ += 1;
         }
         var _loc10_:UISkin = UIManager.getUISkin("split_vertical");
         _loc10_.height = 388;
         _loc10_.x = 145;
         _loc10_.y = 10;
         this.addChild(_loc10_);
         var _loc11_:UISkin = UIManager.getUISkin("split_vertical");
         _loc11_.height = 388;
         _loc11_.x = 220;
         _loc11_.y = 10;
         this.addChild(_loc11_);
         var _loc12_:UISkin = UIManager.getUISkin("split_vertical");
         _loc12_.height = 388;
         _loc12_.x = 385;
         _loc12_.y = 10;
         this.addChild(_loc12_);
         var _loc13_:UISkin = UIManager.getUISkin("split_vertical");
         _loc13_.height = 388;
         _loc13_.x = 510;
         _loc13_.y = 10;
         this.addChild(_loc13_);
         this.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
      }
      
      private function onPageChangeHandler(param1:PageNavigatorEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GET_APPLY_LIST,[(this.pageNavigator.currentPage - 1) * this.maxPagePlayer,this.maxPagePlayer]);
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         if(this.requestPlayerList.indexOf(param1.target) >= 0)
         {
            this.selectedItem = param1.target as RequistionItem;
            Menu.createMenu(80,22).addEventListener(ListEvent.selected_Change,this.selectChange_Handler);
            _loc2_ = param1.target.localToGlobal(new Point(param1.localX,param1.localY));
            Menu.show(_loc2_.x,_loc2_.y,this.getMenuData());
         }
      }
      
      private function getMenuData() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push({
            "label":Globalization.chengyuancaozuo,
            "child":[{
               "label":Globalization.tongguo,
               "type":UnionMenuType.ASSENT
            },{
               "label":Globalization.jujue,
               "type":UnionMenuType.DECLINATURE
            }]
         });
         _loc1_.push({
            "label":Globalization.chakan,
            "type":UnionMenuType.USERINFO
         });
         _loc1_.push({
            "label":Globalization.siliao,
            "type":UnionMenuType.PRIVATECHAT
         });
         _loc1_.push({
            "label":Globalization.jiaweihaoyou,
            "type":UnionMenuType.DELETE_FRIEND
         });
         _loc1_.push({
            "label":Globalization.jiaruheimingdan,
            "type":UnionMenuType.DELETE_BLACK
         });
         return _loc1_;
      }
      
      private function selectChange_Handler(param1:ListEvent) : void
      {
         Menu.hide();
         var _loc2_:Object = param1.data;
         switch(_loc2_.type)
         {
            case UnionMenuType.ASSENT:
               AppFacade.instance.sendNotification(NoticeConst.UNION_AGREE,this.selectedItem.userID);
               break;
            case UnionMenuType.DECLINATURE:
               AppFacade.instance.sendNotification(NoticeConst.UNION_REFUSE,this.selectedItem.userID);
               break;
            case UnionMenuType.USERINFO:
               AppFacade.instance.sendNotification(NoticeConst.CS_USER_GETUSER_DETAILINFOBYYID,[this.selectedItem.userID,this.selectedItem.userName]);
               break;
            case UnionMenuType.PRIVATECHAT:
               AppFacade.instance.sendNotification(NoticeConst.CHAT_PRIVATECHAT,[this.selectedItem.userID,this.selectedItem.userName]);
               break;
            case UnionMenuType.DELETE_FRIEND:
               AppFacade.instance.sendNotification(NoticeConst.ADD_FRIEND_BYID,this.selectedItem.userID);
               break;
            case UnionMenuType.DELETE_BLACK:
               AppFacade.instance.sendNotification(NoticeConst.ADD_BLACK,this.selectedItem.userID);
         }
      }
      
      public function setRequisitionList(param1:Array, param2:int) : void
      {
         var _loc5_:RequistionItem = null;
         var _loc3_:uint = Math.ceil(param2 / this.maxPagePlayer);
         if(_loc3_ == 0)
         {
            _loc3_ = 1;
         }
         if(this.pageNavigator.currentPage > _loc3_)
         {
            this.pageNavigator.currentPage = _loc3_;
         }
         this.pageNavigator.totalPage = _loc3_;
         var _loc4_:int = int(this.requestPlayerList.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_ = this.requestPlayerList[_loc6_] as RequistionItem;
            if(param1[_loc6_] != null)
            {
               if(param1[_loc6_].vip > 7)
               {
                  _loc5_.setValues(param1[_loc6_].uname,param1[_loc6_].level,param1[_loc6_].contribute_data,param1[_loc6_].vip,int(param1[_loc6_].status) == 1 ? Globalization.zaixian : Globalization.lixian,param1[_loc6_].uid,true);
               }
               else
               {
                  _loc5_.setValues(param1[_loc6_].uname,param1[_loc6_].level,param1[_loc6_].contribute_data,param1[_loc6_].vip,int(param1[_loc6_].status) == 1 ? Globalization.zaixian : Globalization.lixian,param1[_loc6_].uid);
               }
               _loc5_.visible = true;
            }
            else
            {
               _loc5_.visible = false;
            }
            _loc6_ += 1;
         }
      }
      
      public function updateRequest() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GET_APPLY_LIST,[(this.pageNavigator.currentPage - 1) * this.maxPagePlayer,this.maxPagePlayer]);
      }
   }
}

