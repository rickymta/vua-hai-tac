package game.modules.world.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.research.view.ItemContent;
   import game.modules.world.mediator.OrderWindowMediator;
   import game.modules.world.view.com.OrderItem;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class OrderWindow extends PopUpWindow
   {
      
      public static var autoOrderItem:OrderItem;
      
      private var lbl1:Label;
      
      private var lbl2:Label;
      
      private var lbl3:Label;
      
      private var lbl4:Label;
      
      private var lbl5:Label;
      
      private var lbl6:Label;
      
      public var lblname:ItemContent;
      
      public var lbllevel:ItemContent;
      
      public var lblalreadysum:ItemContent;
      
      public var lblsum:ItemContent;
      
      public var lbltimes:ItemContent;
      
      public var lblKitchenLevel:ItemContent;
      
      public var page:PageNavigator;
      
      private var orderItems:Array;
      
      private var startX:int = 30;
      
      private var startY:int = 90;
      
      private var maxX:int = 3;
      
      private var maxY:int = 4;
      
      public var btnFast:ImgButton;
      
      public var uid:int;
      
      public var dataList:Array;
      
      public var pageMax:int;
      
      public var countMax:int = 12;
      
      private var countTimer:CountTimer;
      
      public var refreshTimes:int = 5000;
      
      public var myOrder_time:Number;
      
      public var mydata:Object;
      
      private var beOrderCount:int;
      
      public function OrderWindow()
      {
         super(522,415);
         this.init();
         this.setTitleImageData(AssetManager.getImgData("title_order"));
         this.isLive = false;
         AppFacade.instance.registerMediator(new OrderWindowMediator(null,this));
      }
      
      private function init() : void
      {
         this.lblname = new ItemContent(214,TextFormatLib.format_0xFFB932_12px,TextFormatLib.format_0xFFED89_12px);
         this.lbllevel = new ItemContent(120,TextFormatLib.format_0xFFB932_12px,TextFormatLib.format_0xfff5ce_12px);
         this.lbltimes = new ItemContent(190,TextFormatLib.format_0xFFB932_12px,TextFormatLib.format_0x00a8ff_12px);
         this.lblsum = new ItemContent(120,TextFormatLib.format_0xFFB932_12px,TextFormatLib.format_0xfff5ce_12px);
         this.lblalreadysum = new ItemContent(120,TextFormatLib.format_0xFFB932_12px,TextFormatLib.format_0xfff5ce_12px);
         this.lblKitchenLevel = new ItemContent(120,TextFormatLib.format_0xFFB932_12px,TextFormatLib.format_0xfff5ce_12px);
         this.lblKitchenLevel.title = Globalization.getString("Gl.107");
         this.lblname.title = Globalization.wanjianichen;
         this.lbllevel.title = Globalization.chuyidengji;
         this.lbltimes.title = Globalization.lengqueshijian;
         this.lblsum.title = Globalization.dingdancishu;
         this.lblalreadysum.title = Globalization.getString("Gl.108");
         addChild(this.lblname);
         this.lblname.x = 15;
         this.lblname.y = 42;
         addChild(this.lbllevel);
         this.lbllevel.y = this.lblname.y;
         this.lbllevel.x = this.lblname.x + 227;
         addChild(this.lbltimes);
         this.lbltimes.y = this.lblname.y + 24;
         this.lbltimes.x = this.lblname.x;
         addChild(this.lblsum);
         this.lblsum.y = this.lbltimes.y;
         this.lblsum.x = this.lbllevel.x;
         addChild(this.lblalreadysum);
         this.lblalreadysum.y = this.lblsum.y;
         this.lblalreadysum.x = this.lblsum.x + 137;
         addChild(this.lblKitchenLevel);
         this.lblKitchenLevel.x = this.lblalreadysum.x;
         this.lblKitchenLevel.y = this.lbllevel.y;
         this.btnFast = new ImgButton(UIManager.getMultiUISkin("btn_CD"));
         addChild(this.btnFast);
         this.btnFast.y = this.lbltimes.y;
         this.btnFast.x = this.lbltimes.x + 196;
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(494,306);
         addChild(_loc1_);
         _loc1_.x = 15;
         _loc1_.y = 90;
         this.startX = _loc1_.x + 10;
         this.startY = _loc1_.y + 10;
         this.page = new PageNavigator();
         addChild(this.page);
         this.page.y = 364;
         this.page.x = 220;
         this.orderItems = new Array();
         this.countTimer = new CountTimer();
         this.countTimer.addEventListener(CountTimer.EVENT_TIMER,this.updateCountTimer);
         this.countTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.completeCountTimer);
         this.refreshList([{"id":1},{"id":1},{"id":1},{"id":1},{"id":1},{"id":1},{"id":1},{"id":1},{"id":1},{"id":1},{"id":1}]);
      }
      
      private function updateCountTimer(param1:Event) : void
      {
         this.lbltimes.contentColor = 16759090;
         this.lbltimes.content = this.countTimer.nextTimeFormat;
      }
      
      private function completeCountTimer(param1:Event) : void
      {
         this.btnFast.visible = false;
         this.lbltimes.content = Globalization.getString("Gl.109");
         this.lbltimes.contentColor = 65280;
      }
      
      override public function show(param1:Object) : void
      {
         autoOrderItem = null;
         this.cleartAll();
         this.page.init(1,1);
         this.lblname.content = param1.name;
         this.btnFast.visible = false;
         this.uid = param1.uid;
         AppFacade.instance.sendNotification(NoticeConst.CS_PORT_LOOKORDERIFNO,MainData.getInstance().userData.uid);
         AppFacade.instance.sendNotification(NoticeConst.CS_PORT_LOOKORDERIFNO,this.uid);
      }
      
      private function cleartAll() : void
      {
         var _loc1_:OrderItem = null;
         for each(_loc1_ in this.orderItems)
         {
            this.removeChild(_loc1_);
            _loc1_.dispose();
         }
         this.orderItems.length = 0;
      }
      
      private function refreshList(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:OrderItem = null;
         this.cleartAll();
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         while(_loc3_ < this.maxY)
         {
            _loc4_ = 0;
            while(_loc4_ < this.maxX)
            {
               if(!param1[_loc2_])
               {
                  return;
               }
               _loc5_ = param1[_loc2_];
               _loc6_ = new OrderItem();
               addChild(_loc6_);
               this.orderItems.push(_loc6_);
               _loc6_.setData(_loc5_);
               _loc6_.x = _loc4_ * 160 + this.startX;
               _loc6_.y = _loc3_ * 67 + this.startY;
               _loc6_.addEventListener(OrderItem.OrderButtonEvent,this.clickOrder);
               _loc2_++;
               _loc4_++;
            }
            _loc3_++;
         }
      }
      
      public function initPage() : void
      {
         this.pageMax = Math.ceil(this.dataList.length / this.countMax);
         if(this.pageMax == 0)
         {
            this.pageMax = 1;
         }
         this.page.init(this.pageMax,this.pageMax);
         this.refreshPage(this.page.currentPage);
      }
      
      public function refreshPage(param1:int) : void
      {
         var _loc2_:Array = [];
         param1--;
         var _loc3_:int = param1 * this.countMax;
         while(_loc3_ < param1 * this.countMax + this.countMax)
         {
            if(!this.dataList[_loc3_])
            {
               break;
            }
            _loc2_.push(this.dataList[_loc3_]);
            _loc3_++;
         }
         this.refreshList(_loc2_);
      }
      
      private function clickOrder(param1:Event) : void
      {
         var _loc5_:String = null;
         var _loc2_:XML = XmlManager.kitchen.elements()[0];
         if(MainData.getInstance().kitchenData.surOrderTimes <= 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Globalization.260")});
            return;
         }
         if(this.beOrderCount >= int(_loc2_.@receiveOrderNum))
         {
            _loc5_ = StringUtil.substitute(Globalization.getString("Globalization.262"),this.lblname.content);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":_loc5_});
            return;
         }
         var _loc3_:Number = this.mydata.order_cd_time - TimeManager.getInstance().getTime() / 1000;
         if(_loc3_ > 0)
         {
            autoOrderItem = param1.currentTarget as OrderItem;
            this.btnFast.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            return;
         }
         var _loc4_:Object = OrderItem(param1.currentTarget).getData();
         AppFacade.instance.sendNotification(NoticeConst.CS_PORT_PLACEORDER,[this.uid,_loc4_.id]);
      }
      
      public function refreshSelf(param1:Object) : void
      {
         var kitchenXML:XML;
         var id:int;
         var xml:XML = null;
         var totalTimes:int = 0;
         var data:Object = param1;
         if(data.uid != MainData.getInstance().userData.uid)
         {
            return;
         }
         kitchenXML = XmlManager.kitchen.elements()[0];
         id = Config.TOPLIMIT_ORDER_TIMES;
         xml = XmlManager.getXml("top_limit").children().(@id == id)[0];
         totalTimes = int(xml.@topLimit);
         this.lblsum.content = StringUtil.substitute("{0}/{1}",MainData.getInstance().kitchenData.surOrderTimes,totalTimes);
         this.mydata = data;
         this.refreshCD();
      }
      
      private function refreshCD(param1:Boolean = false) : void
      {
         var _loc2_:Number = this.mydata.order_cd_time - TimeManager.getInstance().getTime() / 1000;
         this.myOrder_time = this.mydata.order_cd_time;
         if(param1)
         {
            _loc2_ = 0;
         }
         if(_loc2_ > 0)
         {
            this.countTimer.start(_loc2_);
            this.btnFast.visible = true;
         }
         else
         {
            this.countTimer.stop();
            this.completeCountTimer(null);
         }
      }
      
      public function clearCD() : void
      {
         this.mydata.order_cd_time = TimeManager.getInstance().getTime() / 1000;
         this.refreshCD(true);
      }
      
      public function orderReturn(param1:Object) : void
      {
         var kitchenXML:XML;
         var topLimitOrderNum:int;
         var id:int;
         var v:int = 0;
         var arr:Array = null;
         var xml:XML = null;
         var totalTimes:int = 0;
         var i:int = 0;
         var data:Object = param1;
         if(data == "err")
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_PORT_LOOKORDERIFNO,this.uid);
            return;
         }
         kitchenXML = XmlManager.kitchen.elements()[0];
         v = int(kitchenXML.@receiveOrderNum) - data.targetUserBeOrderTimes;
         arr = MainData.getInstance().friendData.friendList;
         topLimitOrderNum = int((XmlManager.topLimit.top_limit[10] as XML).@topLimit);
         if(v == 0)
         {
            this.lblalreadysum.content = Globalization.getString("Gl.110");
            arr = MainData.getInstance().friendData.friendList;
            i = 0;
            while(i < arr.length)
            {
               if(arr[i].fuid == this.uid)
               {
                  arr[i].can_be_order = 0;
                  break;
               }
               i++;
            }
            AppFacade.instance.sendNotification(NoticeConst.CS_REFRESH_ORDERDATA);
         }
         else
         {
            this.lblalreadysum.content = v + "/" + int(kitchenXML.@receiveOrderNum);
         }
         this.beOrderCount = data.targetUserBeOrderTimes;
         this.mydata.order_cd_time = data.cdTime;
         v = int(this.mydata.order_times);
         v += 1;
         if(v >= int(kitchenXML.@giveOrderNum))
         {
            v = int(kitchenXML.@giveOrderNum);
         }
         this.mydata.order_times = v;
         id = Config.TOPLIMIT_ORDER_TIMES;
         xml = XmlManager.getXml("top_limit").children().(@id == id)[0];
         totalTimes = int(xml.@topLimit);
         this.lblsum.content = StringUtil.substitute("{0}/{1}",MainData.getInstance().kitchenData.surOrderTimes,totalTimes);
         this.refreshCD();
      }
      
      public function refreshTarget(param1:Object, param2:Boolean = true) : void
      {
         var _loc5_:XML = null;
         var _loc3_:XML = XmlManager.kitchen.elements()[0];
         this.lbllevel.content = param1.lv;
         this.lblKitchenLevel.content = param1.kitchen_Lv;
         var _loc4_:int = int(_loc3_.@receiveOrderNum) - param1.be_order_times;
         if(_loc4_ == 0)
         {
            this.lblalreadysum.content = Globalization.getString("Gl.110");
         }
         else
         {
            this.lblalreadysum.content = _loc4_ + "/" + int(_loc3_.@receiveOrderNum).toString();
         }
         this.beOrderCount = param1.be_order_times;
         if(!param2)
         {
            return;
         }
         this.dataList = [];
         for each(_loc5_ in XmlManager.dishConf)
         {
            if(int(_loc5_.@makeLevel) <= int(param1.lv))
            {
               this.dataList.push({
                  "id":_loc5_.@id,
                  "lv":_loc5_.@makeLevel
               });
            }
         }
         this.dataList.sortOn("lv",Array.NUMERIC);
         this.dataList.splice(0,this.dataList.length - 1);
         this.initPage();
      }
      
      override public function dispose() : void
      {
         OrderWindow.autoOrderItem = null;
         this.countTimer.stop();
         this.countTimer.removeEventListener(TimerEvent.TIMER,this.updateCountTimer);
         this.cleartAll();
         AppFacade.instance.removeMediator(OrderWindowMediator.NAME);
         super.dispose();
      }
   }
}

