package union.mediators
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.ModuleData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.UIManager;
   import game.mvc.NoticeConst;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import union.command.UnionTechCommand;
   import union.proxy.UnionTechProxy;
   import union.view.BuyUnionSkillPtWin;
   import union.view.UnionTechView;
   import union.view.component.UnionTechSprite;
   import util.Globalization;
   
   public class UnionTechViewMediator extends PirateMediator
   {
      
      public static const NAME:String = "UnionTechViewMediator";
      
      public static var itemTime:Number = 300;
      
      public static var isAutoUpLevel:Boolean = false;
      
      public var coolTime:Number;
      
      public var selectedBmp:UISkin;
      
      public var focusBmp:UISkin;
      
      public var selectData:Array;
      
      public var selectItem:UISprite;
      
      private var isforbid:Boolean = false;
      
      private var isOpenVip:Boolean;
      
      private var openVipLevel:int = 2;
      
      private var showBtnVipLevel:int = 0;
      
      public function UnionTechViewMediator(param1:String = null, param2:Object = null)
      {
         var mediatorName:String = param1;
         var viewComponent:Object = param2;
         super(NAME,viewComponent);
         checkDataAvialable(function():void
         {
         });
         this.selectedBmp = UIManager.getUISkin("selected_general");
         this.focusBmp = UIManager.getUISkin("focus_general");
         this.selectedBmp.setSize(200 + 8,85 + 8);
         this.focusBmp.setSize(200,85);
         this.selectedBmp.x = -4;
         this.selectedBmp.y = -4;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.selectedBmp.dispose();
         this.focusBmp.dispose();
         this.selectItem = null;
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().shipData];
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.TO_GET_REFRESH_UNIONTECHINFO,NoticeConst.SC_GET_UNIONTECHINFO,NoticeConst.SC_UNIONTECH_LVLUP,NoticeConst.CLICK_BUY_UNIONPOINT,NoticeConst.SC_GET_BUYPOINTUNION_INFO,NoticeConst.SC_BUY_UNIONSKILL_POINT,NoticeConst.TO_GET_GUILDSKILL_POINT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _confirmPOP:Function;
         var data:Object = null;
         var id:int = 0;
         var buyType:int = 0;
         var costNum:int = 0;
         var addPtNum:int = 0;
         var num:int = 0;
         var buyWin:BuyUnionSkillPtWin = null;
         var curMo:BuyUnionSkillPtWin = null;
         var i:int = 0;
         var item:UnionTechSprite = null;
         var notification:INotification = param1;
         data = notification.getBody();
         switch(notification.getName())
         {
            case NoticeConst.TO_GET_REFRESH_UNIONTECHINFO:
               sendNotification(NoticeConst.CS_GET_UNIONTECHINFO);
               break;
            case NoticeConst.SC_GET_UNIONTECHINFO:
               ModuleData.unionSkillPoint = int(data.TechPoint);
               this.updateList(data.level);
               this.refreshInfo();
               this.getView().changeVisible(true);
               break;
            case NoticeConst.SC_UNIONTECH_LVLUP:
               ModuleData.unionSkillPoint = int(data.TechPoint);
               id = int(data.id);
               i = 0;
               while(i < this.getView().listPane.numChildren)
               {
                  item = this.getView().listPane.getChildAt(i) as UnionTechSprite;
                  if(item)
                  {
                     if(item.getData().id == id)
                     {
                        item.getData().lv = item.getData().lv + 1;
                     }
                     item.update();
                  }
                  i++;
               }
               this.refreshInfo();
               break;
            case NoticeConst.CLICK_BUY_UNIONPOINT:
               buyType = int(data.type);
               costNum = int(data.cost);
               addPtNum = int(data.getNum);
               if(buyType != 0)
               {
                  if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_UNIONSKILL_POINT_TIP))
                  {
                     sendNotification(NoticeConst.CS_BUY_UNIONSKILL_POINT,{
                        "type":buyType,
                        "num":costNum,
                        "addPt":addPtNum
                     });
                  }
                  else
                  {
                     _confirmPOP = function(param1:String, param2:String, param3:int, param4:String = ""):void
                     {
                        var pop:ConfirmSwitchShowWindow = null;
                        var dt:Array = null;
                        var _check:Function = null;
                        var _confirmCallback:Function = null;
                        var popTXT:String = param1;
                        var note:String = param2;
                        var node:int = param3;
                        var onlyName:String = param4;
                        _check = function():void
                        {
                           dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
                           sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
                        };
                        _confirmCallback = function():void
                        {
                           sendNotification(note,{
                              "type":buyType,
                              "num":costNum,
                              "addPt":addPtNum
                           });
                        };
                        var par:UISprite = facade.retrieveMediator(UnionTechViewMediator.NAME).getViewComponent() as UISprite;
                        pop = PopUpCenter.confirmSwitchShowWin(par,onlyName,popTXT + "\r\n",_confirmCallback,null,0,true);
                        (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
                     };
                     _confirmPOP(StringUtil.substitute(Globalization.getString("unionTechSkill.15"),costNum,addPtNum),NoticeConst.CS_BUY_UNIONSKILL_POINT,CloseNoticeFuncNode.NODE_UNIONSKILL_POINT_TIP);
                  }
               }
               else
               {
                  sendNotification(NoticeConst.CS_BUY_UNIONSKILL_POINT,{
                     "type":buyType,
                     "num":costNum,
                     "addPt":addPtNum
                  });
               }
               break;
            case NoticeConst.SC_GET_BUYPOINTUNION_INFO:
               num = int(data);
               buyWin = new BuyUnionSkillPtWin(num);
               PopUpCenter.addPopUp(BuyUnionSkillPtWin.NAME,buyWin,true,true);
               break;
            case NoticeConst.SC_BUY_UNIONSKILL_POINT:
               curMo = PopUpCenter.getWinByName(BuyUnionSkillPtWin.NAME) as BuyUnionSkillPtWin;
               curMo.refreshBtn(data.times);
               this.updateList(data.level);
               this.getView().changeVisible(true);
               this.refreshInfo();
               break;
            case NoticeConst.TO_GET_GUILDSKILL_POINT:
               sendNotification(NoticeConst.CS_GET_BUYPOINTUNION_INFO);
         }
      }
      
      private function updateList(param1:Object) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:UISprite = null;
         var _loc5_:Object = null;
         var _loc6_:UnionTechSprite = null;
         this.focusBmp.parent && this.focusBmp.parent.removeChild(this.focusBmp);
         this.selectedBmp.parent && this.selectedBmp.parent.removeChild(this.selectedBmp);
         while(this.getView().listPane.numChildren)
         {
            _loc4_ = this.getView().listPane.removeChildAt(0) as UISprite;
            _loc4_.dispose();
         }
         var _loc2_:int = 0;
         for(_loc3_ in param1)
         {
            _loc5_ = new Object();
            _loc5_.id = int(_loc3_);
            _loc5_.lv = int(param1[_loc3_]);
            _loc6_ = new UnionTechSprite();
            _loc6_.buttonMode = true;
            _loc6_.addEventListener(MouseEvent.CLICK,this.clickItem);
            _loc6_.btnUpLevel.addEventListener(MouseEvent.CLICK,this.clickUpLevel);
            _loc6_.addEventListener(MouseEvent.ROLL_OUT,this.mouseOut);
            _loc6_.addEventListener(MouseEvent.ROLL_OVER,this.mouseOver);
            _loc6_.x = _loc2_ % 3 * (200 + 11) + 8;
            _loc6_.y = int(_loc2_ / 3) * (85 + 7) + 5;
            _loc6_.setData(_loc5_);
            this.getView().listPane.addChild(_loc6_);
            _loc2_++;
         }
         if(this.getView().listPane.numChildren > 0)
         {
            this.getView().listPane.getChildAt(0).dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
      }
      
      private function mouseOver(param1:Event) : void
      {
         var _loc2_:UnionTechSprite = param1.currentTarget as UnionTechSprite;
         this.getView().listPane.addChild(this.focusBmp);
         this.focusBmp.x = _loc2_.x;
         this.focusBmp.y = _loc2_.y;
      }
      
      private function mouseOut(param1:Event) : void
      {
         this.focusBmp.parent && this.focusBmp.parent.removeChild(this.focusBmp);
      }
      
      private function clickItem(param1:Event) : void
      {
         var _loc2_:UnionTechSprite = param1.currentTarget as UnionTechSprite;
         this.selectItem = _loc2_;
         _loc2_.addChild(this.selectedBmp);
      }
      
      private function clickUpLevel(param1:Event) : void
      {
         if(param1)
         {
            this.selectData = UnionTechSprite(DisplayObject(param1.currentTarget).parent.parent).getDatas();
         }
         if(!this.selectData)
         {
            return;
         }
         sendNotification(NoticeConst.CS_UNIONTECH_LVLUP,this.selectData);
      }
      
      public function refreshInfo() : void
      {
         this.getView().lblExperience.content = String(ModuleData.unionSkillPoint);
      }
      
      private function clear() : void
      {
         var _loc1_:UnionTechSprite = null;
         this.selectedBmp.parent && this.selectedBmp.parent.removeChild(this.selectedBmp);
         this.focusBmp.parent && this.focusBmp.parent.removeChild(this.focusBmp);
         while(this.getView().listPane.numChildren)
         {
            _loc1_ = this.getView().listPane.removeChildAt(0) as UnionTechSprite;
            _loc1_ && _loc1_.dispose();
         }
         this.selectData = null;
         this.selectItem = null;
         this.getView().bmp.visible = false;
         this.getView().lblExperience.content = "";
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_GET_UNIONTECHINFO,UnionTechCommand);
         facade.registerCommand(NoticeConst.CS_UNIONTECH_LVLUP,UnionTechCommand);
         facade.registerCommand(NoticeConst.CS_BUY_UNIONSKILL_POINT,UnionTechCommand);
         facade.registerCommand(NoticeConst.CS_GET_BUYPOINTUNION_INFO,UnionTechCommand);
         facade.registerProxy(new UnionTechProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.RESETPASSWORD);
         facade.removeCommand(NoticeConst.CS_UNIONTECH_LVLUP);
         facade.removeCommand(NoticeConst.CS_BUY_UNIONSKILL_POINT);
         facade.removeCommand(NoticeConst.CS_GET_BUYPOINTUNION_INFO);
         facade.removeProxy(UnionTechProxy.NAME);
      }
      
      public function getView() : UnionTechView
      {
         return this.viewComponent as UnionTechView;
      }
   }
}

