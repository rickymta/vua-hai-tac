package choiceness.mvc.view.donate
{
   import choiceness.mvc.mediator.DonateWinMediator;
   import choiceness.mvc.proxy.UserFightInfo;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.data.group.HeroDataUtil;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.events.BaseEvent;
   import game.items.framework.templates.Template_BaseItem;
   import game.items.framework.templates.Template_CardItem;
   import game.items.framework.templates.Template_Demon;
   import game.items.framework.templates.Template_DirectUse;
   import game.items.framework.templates.Template_Equipment;
   import game.items.framework.templates.Template_Fish;
   import game.items.framework.templates.Template_Gem;
   import game.items.framework.templates.Template_GoodWill;
   import game.items.framework.templates.Template_PetEgg;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.Guid;
   import util.Globalization;
   import util.createLabel;
   
   public class DonateWin extends PopUpWindow implements IDropable
   {
      
      public static const NAME:String = "choiceness.mvc.view.donate.donateWin";
      
      private var items:Dictionary;
      
      public var donateBtn:Button;
      
      public var addAllBtn:Button;
      
      private var _arr:Array;
      
      private var _num:int;
      
      private var bag:DonateBag;
      
      private var _box:UIBox;
      
      private var _scroll:ScrollPane;
      
      private var icon:Icon;
      
      private var txt_name:Label;
      
      private var txt_lv:Label;
      
      private var txt_fight:Label;
      
      private var txt_cheer:Label;
      
      private var _data:UserFightInfo;
      
      private var btn_see:Button;
      
      public function DonateWin()
      {
         super(420,525);
         this.isLive = false;
         this.allowDrag = true;
         this.items = new Dictionary();
         this.initUI();
         this.donateBtn = new Button(Globalization.getString("hero.28"),null,75);
         this.donateBtn.x = 230;
         this.donateBtn.y = 385 + 25;
         addChild(this.donateBtn);
         this.donateBtn.enabled = false;
         this.donateBtn.addEventListener(MouseEvent.CLICK,this.donateClick);
         this.addAllBtn = new Button(Globalization.getString("peakFightRank.26"),null,75);
         this.addAllBtn.x = 105;
         this.addAllBtn.y = 385 + 25;
         addChild(this.addAllBtn);
         this.addAllBtn.addEventListener(MouseEvent.CLICK,this.addAllClick);
         this._scroll = new ScrollPane(315,110);
         this._box = new UIBox();
         this._box.styleToLine(6);
         addChild(this._scroll);
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(315,110);
         this._scroll.addChildAt(_loc1_,0);
         this._scroll.addToPane(this._box);
         this._scroll.x = 50;
         this._scroll.y = 155;
         this.bag = new DonateBag();
         this.addChild(this.bag);
         this.bag.x = 50;
         this.bag.y = 270 + 25;
         AppFacade.instance.registerMediator(new DonateWinMediator(this));
      }
      
      protected function addAllClick(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.SC_KINGPEAK_CHOICENESS_ADDALL);
      }
      
      private function initUI() : void
      {
         setTitleImageData(AssetManager.getImgData("tf_contribute"));
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         addChild(_loc1_);
         _loc1_.x = 10;
         _loc1_.y = 35;
         _loc1_.setSize(400,480);
         var _loc2_:UISkin = UIManager.getUISkin("icon_bg");
         _loc2_.x = 65;
         _loc2_.y = 55;
         addChild(_loc2_);
         this.icon = new Icon();
         this.icon.x = 65;
         this.icon.y = 55;
         addChild(this.icon);
         this.txt_name = createLabel("",180,54,0,this);
         createLabel(Globalization.getString("ServiceChallenge.23"),180,74,0,this);
         this.txt_lv = createLabel("",215,74,0,this);
         createLabel(Globalization.getString("ServiceChallenge.24"),180,89,0,this);
         this.txt_fight = createLabel("",215,89,0,this);
         createLabel(Globalization.getString("peakFightRank.27"),180,107,0,this);
         this.txt_cheer = createLabel("",225,107,0,this);
         createLabel(Globalization.getString("peakFightRank.3"),100,425 + 25,0,this);
         createLabel(Globalization.getString("peakFightRank.4"),100,445 + 25,0,this);
         createLabel(Globalization.getString("peakFightRank.5"),100,465 + 25,0,this);
         var _loc3_:UISkin = UIManager.getUISkin("tf_gift");
         addChild(_loc3_);
         _loc3_.x = 36;
         _loc3_.y = 272;
         this.btn_see = new Button(Globalization.getString("peakFightRank.57"),TextFormatLib.format_0xFFB932_12px,75);
         this.btn_see.x = 180;
         this.btn_see.y = 125;
         addChild(this.btn_see);
         this.btn_see.addEventListener(MouseEvent.CLICK,this.onSeeGiftHandler);
         _loc3_ = UIManager.getUISkin("tf_getGift");
         addChild(_loc3_);
         _loc3_.x = 36;
         _loc3_.y = 133;
      }
      
      protected function onSeeGiftHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_KINGPEAK_CHOICENESS_SEEGIFT,{
            "Pid":this._data.pid,
            "Sid":this._data.server_id
         });
      }
      
      private function donateClick(param1:MouseEvent) : void
      {
         var _loc2_:DonateItemAlert = new DonateItemAlert(this.confirmFun);
         PopUpCenter.addPopUp(DonateItemAlert.NAME,_loc2_,false,true,this._arr);
         _loc2_.y = 195;
      }
      
      public function confirmFun(param1:Array, param2:int) : void
      {
         this._num = param2;
         if(param1)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_KINGPEAK_CHOICENESS_GETGIFT,[param1,param2,this._data.pid,this._data.server_id,this._data.uid]);
         }
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var _loc4_:SlotItem = null;
         var _loc5_:DonateAlert = null;
         switch(param1)
         {
            case DragManager.OVER:
            case DragManager.OUT:
               break;
            case DragManager.DROP:
               _loc4_ = SlotItem(param2.data);
               if(_loc4_.num == 1)
               {
                  this.confirmSell(_loc4_,_loc4_.num);
               }
               else
               {
                  _loc5_ = new DonateAlert(_loc4_,null,true,this.confirmSell);
                  PopUpCenter.addPopUp(Guid.getUID(),_loc5_,true,true);
               }
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      public function freshDataItem(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:DonateItem = null;
         this._arr = param1;
         if(param1.length == 0 || param1 == null)
         {
            this.donateBtn.enabled = false;
         }
         while(this._box.numChildren)
         {
            this._box.removeChildAt(0);
         }
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            _loc6_ = new DonateItem();
            _loc6_.visible = true;
            _loc6_.name = param1[_loc2_].slotItem.item.item_id.toString();
            _loc6_.setItems(param1[_loc2_]);
            _loc6_.addEventListener("DOUBLE_CLICK",this.onDouble);
            _loc6_.buttonMode = true;
            this.donateBtn.enabled = true;
            this._box.addChild(_loc6_);
            _loc2_++;
         }
         var _loc4_:Number = 0;
         for each(_loc5_ in param1)
         {
            if(SlotItem(_loc5_.slotItem).item.template is Template_Fish)
            {
               _loc3_ = int(Template_Fish(SlotItem(_loc5_.slotItem).item.template).addPeakFightHonor);
            }
            else if(SlotItem(_loc5_.slotItem).item.template is Template_Equipment)
            {
               _loc3_ = int(Template_Equipment(SlotItem(_loc5_.slotItem).item.template).addPeakFightHonor);
            }
            else if(SlotItem(_loc5_.slotItem).item.template is Template_BaseItem)
            {
               _loc3_ = int(Template_BaseItem(SlotItem(_loc5_.slotItem).item.template).addPeakFightHonor);
            }
            else if(SlotItem(_loc5_.slotItem).item.template is Template_GoodWill)
            {
               _loc3_ = int(Template_GoodWill(SlotItem(_loc5_.slotItem).item.template).addPeakFightHonor);
            }
            else if(SlotItem(_loc5_.slotItem).item.template is Template_DirectUse)
            {
               _loc3_ = int(Template_DirectUse(SlotItem(_loc5_.slotItem).item.template).addPeakFightHonor);
            }
            else if(SlotItem(_loc5_.slotItem).item.template is Template_PetEgg)
            {
               _loc3_ = int(Template_PetEgg(SlotItem(_loc5_.slotItem).item.template).addPeakFightHonor);
            }
            else if(SlotItem(_loc5_.slotItem).item.template is Template_CardItem)
            {
               _loc3_ = int(Template_CardItem(SlotItem(_loc5_.slotItem).item.template).addPeakFightHonor);
            }
            else if(SlotItem(_loc5_.slotItem).item.template is Template_Demon)
            {
               _loc3_ = int(Template_Demon(SlotItem(_loc5_.slotItem).item.template).addPeakFightHonor);
            }
            else
            {
               _loc3_ = int(Template_Gem(SlotItem(_loc5_.slotItem).item.template).addPeakFightHonor);
            }
            _loc4_ += _loc3_ * _loc5_.num;
         }
      }
      
      private function onDouble(param1:MouseEvent) : void
      {
         dispatchEvent(new BaseEvent("ItemDonate",param1.currentTarget._data));
      }
      
      override public function close() : void
      {
         super.close();
         if(PopUpCenter.containsWin(ModuleName.DONATEBAG))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.DONATEBAG,ModuleParams.act_Close,false,false));
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(DonateWinMediator.NAME);
      }
      
      private function confirmSell(param1:SlotItem, param2:uint) : void
      {
         var _loc3_:Object = {
            "slotItem":param1,
            "num":param2
         };
         dispatchEvent(new BaseEvent("DonateItem",_loc3_));
         AppFacade.instance.sendNotification(NoticeConst.DONATEDATA,_loc3_);
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.x = 546;
      }
      
      public function setData(param1:UserFightInfo) : void
      {
         if(param1)
         {
            this._data = param1;
            this.icon.setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroBigHeadImgBytid(param1.htid)));
            this.txt_name.text = param1.uname;
            this.txt_lv.text = param1.level.toString();
            this.txt_fight.text = param1.fightForce[param1.final_rank] ? String(param1.fightForce[param1.final_rank]) : Globalization.getString("challenge.14");
            this.txt_cheer.text = param1.totalPopular.toString();
         }
      }
   }
}

