package strengthen.mvc.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroData;
   import game.data.group.HeroDevilFruit;
   import game.drag.DragManager;
   import game.drag.DragSourceTypeLib;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.events.BaseEvent;
   import game.events.PageNavigatorEvent;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IDevilFruitInterface;
   import game.items.framework.interfaces.IDressInterface;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.interfaces.IPartnerDress;
   import game.items.framework.interfaces.ITreasureInterface;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.FashionDress;
   import game.items.framework.items.Item;
   import game.items.framework.items.PartnerDress;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_DevilFruit;
   import game.items.framework.templates.Template_Dress;
   import game.items.framework.templates.Template_Equipment;
   import game.items.framework.templates.Template_PartnerDress;
   import game.items.framework.templates.Template_Treasure;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.rapidWay.CheckRapidWayOpen;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.friut.DelFruitPanel;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mx.utils.StringUtil;
   import strengthen.events.SelectWeaponEvent;
   import strengthen.mvc.view.mc.EquipPanelMC;
   import strengthen.mvc.view.mc.FruitBagPanel;
   import strengthen.mvc.view.mc.FruitPanel;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class EquipPanel extends UISprite implements IDropable
   {
      
      public static const OPENBAGDATA:String = "OPENBAGDATA";
      
      public var equipMC:EquipPanelMC;
      
      private var _heroID:int;
      
      private var _items:Array;
      
      private var _selectItem:int;
      
      private var _selectIndex:int;
      
      public var fruitBagMC:FruitBagPanel;
      
      public var fruitMC:FruitPanel;
      
      public var slectHero:int;
      
      private var selectSlot:Slot;
      
      private var positionOnHero:int;
      
      private var flag:Boolean;
      
      private var movieID:int;
      
      private var _rapidModuleName:String;
      
      public function EquipPanel()
      {
         super();
         this.equipMC = new EquipPanelMC();
         addChild(this.equipMC);
         this.equipMC.btn_bag.addEventListener(MouseEvent.CLICK,this.openBagHandler);
         this.equipMC.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         this.equipMC.rapidWayBtn.addEventListener(MouseEvent.CLICK,this.onRapidWayClick);
         this.fruitMC = new FruitPanel();
         this.fruitMC.addEventListener("SLTECTFRUIT",this.selectFruit);
         this.fruitMC.addEventListener("FRUITUNINSTALL",this.uninstallFruit);
         this.fruitMC.fuseBtn.addEventListener(MouseEvent.CLICK,this.fuseClick);
         this.fruitMC.perfusionBtn.addEventListener(MouseEvent.CLICK,this.perFusionHandler);
         addChild(this.fruitMC);
         this.fruitBagMC = new FruitBagPanel();
         this.fruitBagMC.addEventListener("SLTECTFRUIT",this.selectBagFruit);
         this.fruitBagMC.addEventListener("FRUITINSTALL",this.installFruit);
         this.fruitBagMC.addEventListener("FRUITUNINSTALL",this.uninstallFruit);
         this.fruitBagMC.y = 200;
         addChild(this.fruitBagMC);
      }
      
      public function get heroID() : int
      {
         return this._heroID;
      }
      
      private function onRapidWayClick(param1:MouseEvent) : void
      {
         CheckRapidWayOpen.openModule(this._rapidModuleName);
      }
      
      private function uninstallFruit(param1:BaseEvent) : void
      {
         var _loc2_:DevilFruit = null;
         var _loc3_:int = 0;
         var _loc4_:SlotItem = null;
         if(param1.data is DevilFruit)
         {
            _loc2_ = param1.data as DevilFruit;
            _loc3_ = 0;
            while(_loc3_ < this.fruitMC.arr.length)
            {
               if(this.fruitMC.arr[_loc3_].data == _loc2_)
               {
                  this.positionOnHero = _loc3_;
                  break;
               }
               _loc3_++;
            }
         }
         else
         {
            _loc4_ = param1.data as SlotItem;
            _loc2_ = _loc4_.item as DevilFruit;
            _loc3_ = 0;
            while(_loc3_ < this.fruitMC.arr.length)
            {
               if(this.fruitMC.arr[_loc3_].data == _loc2_)
               {
                  this.positionOnHero = _loc3_;
                  break;
               }
               _loc3_++;
            }
         }
         if(Template_DevilFruit(_loc2_.template).canDeleted == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.115"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else
         {
            PopUpCenter.addPopUp(DelFruitPanel.NAME,new DelFruitPanel(),true,true,[_loc2_,this.slectHero,this.positionOnHero]);
         }
      }
      
      private function installFruit(param1:BaseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         this.positionOnHero = 0;
         var _loc4_:SlotItem = param1.data as SlotItem;
         var _loc5_:int = int(MainData.getInstance().bagData.userBag.getItemGid(_loc4_.item));
         var _loc6_:Array = Template_DevilFruit(_loc4_.item.template).can_equipSlot.split(",");
         if(_loc6_[0] == "")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("fruitInfo.8"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc9_ = int(_loc6_[_loc7_]);
            if(!this.fruitMC.arr[_loc9_].data)
            {
               this.positionOnHero = _loc9_;
               break;
            }
            _loc7_++;
         }
         var _loc8_:HeroData = MainData.getInstance().groupData.indexHeroByid(this.slectHero);
         if(_loc8_)
         {
            _loc10_ = int(_loc8_.getPositionFruitInfo(this.positionOnHero));
         }
         switch(_loc10_)
         {
            case HeroDevilFruit.STATE_CAN_SHOW_AND_OPEN_BUT_EMPTY:
               _loc7_ = 0;
               while(_loc7_ < 3)
               {
                  if(this.fruitMC.arr[_loc7_].data)
                  {
                     if(this.fruitMC.arr[_loc7_].data.itemTemplateID == _loc4_.item.itemTemplateID)
                     {
                        _loc3_ = true;
                        break;
                     }
                  }
                  _loc7_++;
               }
               if(_loc3_)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("Strengthen.131"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.HERO_ADD_DEVILFRUIT,[this.slectHero,_loc4_.item.item_id,_loc5_,this.positionOnHero]);
               }
               break;
            default:
               _loc7_ = 0;
               while(_loc7_ < _loc6_.length)
               {
                  if(_loc8_.getPositionFruitInfo(_loc6_[_loc7_]) == 4)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("Strengthen.127"),
                        "textFormat":TextFormatLib.format_0xFF0000_12px
                     });
                     _loc2_ = true;
                     break;
                  }
                  _loc7_++;
               }
               if(!_loc2_)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("Strengthen.122"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
               }
         }
      }
      
      private function perFusionHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         if(this.selectSlot == null)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Strengthen.154"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(this.fruitBagMC.expApple != 0)
         {
            _loc2_ = int(SlotItem(this.selectSlot.slotItem).item.item_id);
            if(DevilFruit(SlotItem(this.selectSlot.slotItem).item).level == Template_DevilFruit(SlotItem(this.selectSlot.slotItem).item.template).max_lv)
            {
               _loc3_ = int(DevilFruit(SlotItem(this.selectSlot.slotItem).item).quality);
               _loc4_ = MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc3_));
               PopUpCenter.alertWin(StringUtil.substitute(Globalization.getString("Strengthen.155"),_loc4_,SlotItem(this.selectSlot.slotItem).item.name),null,null,false,true);
               return;
            }
            AppFacade.instance.sendNotification(NoticeConst.CS_APPLELEVELUPBYEXP,[_loc2_,this.flag,this.slectHero]);
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("Strengthen.156"),
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
      
      private function fuseClick(param1:MouseEvent) : void
      {
         var _loc2_:SlotItem = null;
         var _loc3_:DevilFruit = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:DevilFruit = null;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            if(this.selectSlot == null)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Strengthen.125"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            _loc2_ = this.selectSlot.slotItem as SlotItem;
            _loc3_ = _loc2_.item as DevilFruit;
            _loc4_ = this.fruitBagMC.bagArr;
            _loc5_ = 0;
            _loc6_ = [];
            if(_loc3_)
            {
               if(_loc3_.level == Template_DevilFruit(_loc3_.template).max_lv)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":HTMLForTextField.getFontTag("[" + _loc3_.name + "]",ItemQualityInfo.getQualityColor(_loc3_.quality),12) + Globalization.getString("gem.2"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               _loc7_ = 0;
               while(_loc7_ < _loc4_.length)
               {
                  _loc8_ = _loc4_[_loc7_].item as DevilFruit;
                  if(_loc3_.item_id != _loc8_.item_id)
                  {
                     if(_loc8_.level == 0)
                     {
                        if(_loc8_.mergeAddExp() != 0 && _loc8_.quality == 1 && Template_DevilFruit(_loc8_.template).can_equipSlot == "")
                        {
                           _loc5_ += _loc8_.exp + _loc8_.mergeAddExp();
                           _loc6_.push(_loc8_);
                        }
                        else if(_loc8_.mergeAddExp() != 0 && _loc8_.quality < _loc3_.quality && _loc8_.quality < 6)
                        {
                           _loc5_ += _loc8_.exp + _loc8_.mergeAddExp();
                           _loc6_.push(_loc8_);
                        }
                     }
                  }
                  _loc7_++;
               }
               if(_loc6_.length == 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("Strengthen.123"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("Strengthen.124"),_loc3_.name,_loc5_),this.fuseAll);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Strengthen.125"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
            }
         }
      }
      
      private function fuseAll() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_FRUIT_MERGEALL,[this.selectSlot,this.flag,this.slectHero]);
      }
      
      public function setSelectFruit() : void
      {
         var _loc1_:DevilFruit = null;
         var _loc2_:Item = null;
         if(SlotItem(this.selectSlot.slotItem).item)
         {
            _loc1_ = SlotItem(this.selectSlot.slotItem).item as DevilFruit;
            if(_loc1_.level == Template_DevilFruit(_loc1_.template).max_lv)
            {
               this.fruitMC.newSlot.setItem(this.getSlotItem(_loc1_,_loc1_.template),false,false,false,false);
               this.fruitMC.afterSlot.setItem(this.getSlotItem(_loc1_,_loc1_.template),false,false,false,false);
               this.fruitMC.nowLabel.text = _loc1_.name;
               this.fruitMC.nowName.text = Globalization.getString("infoMc.4");
               this.fruitMC.afetrLabel.text = _loc1_.name;
               this.fruitMC.afterName.text = Globalization.getString("infoMc.4");
            }
            else
            {
               _loc2_ = _loc1_.clone();
               (_loc2_ as DevilFruit).level = _loc1_.level + 1;
               (_loc2_ as DevilFruit).evo_level = _loc1_.evo_level;
               this.fruitMC.newSlot.setItem(this.getSlotItem(_loc1_,_loc1_.template),false,false,false,false);
               this.fruitMC.afterSlot.setItem(this.getSlotItem(_loc2_,_loc2_.template),false,false,false,false);
               this.fruitMC.nowLabel.text = _loc1_.name;
               this.fruitMC.nowName.text = "+" + String(_loc1_.level);
               this.fruitMC.afetrLabel.text = _loc1_.name;
               this.fruitMC.afterName.text = "+" + String((_loc2_ as DevilFruit).level);
            }
         }
         else
         {
            this.fruitMC.newSlot.setItem(null,false,false);
            this.fruitMC.afterSlot.setItem(null,false,false);
            this.fruitMC.nowLabel.text = "";
            this.fruitMC.nowName.text = "";
            this.fruitMC.afetrLabel.text = "";
            this.fruitMC.afterName.text = "";
         }
      }
      
      private function selectBagFruit(param1:BaseEvent) : void
      {
         var _loc3_:DevilFruit = null;
         var _loc4_:Item = null;
         this.flag = false;
         this.selectSlot = param1.data as Slot;
         this.movieID = SlotItem(this.selectSlot.slotItem).item.item_id;
         this.fruitMC.fuseBtn.filters = [];
         this.fruitMC.fuseBtn.enabled = true;
         var _loc2_:int = 0;
         while(_loc2_ < this.fruitMC.arr.length)
         {
            this.fruitMC.arr[_loc2_].slot.select = false;
            _loc2_++;
         }
         if(param1.data.slotItem.item)
         {
            _loc3_ = param1.data.slotItem.item as DevilFruit;
            if(_loc3_.level == Template_DevilFruit(_loc3_.template).max_lv)
            {
               this.fruitMC.newSlot.setItem(this.getSlotItem(_loc3_,_loc3_.template),false,false,false,false);
               this.fruitMC.afterSlot.setItem(this.getSlotItem(_loc3_,_loc3_.template),false,false,false,false);
               this.fruitMC.nowLabel.text = _loc3_.name;
               this.fruitMC.nowName.text = Globalization.getString("infoMc.4");
               this.fruitMC.afetrLabel.text = _loc3_.name;
               this.fruitMC.afterName.text = Globalization.getString("infoMc.4");
            }
            else
            {
               _loc4_ = _loc3_.clone();
               (_loc4_ as DevilFruit).level = _loc3_.level + 1;
               (_loc4_ as DevilFruit).evo_level = _loc3_.evo_level;
               this.fruitMC.newSlot.setItem(this.getSlotItem(_loc3_,_loc3_.template),false,false,false,false);
               this.fruitMC.afterSlot.setItem(this.getSlotItem(_loc4_,_loc4_.template),false,false,false,false);
               this.fruitMC.nowLabel.text = _loc3_.name;
               this.fruitMC.nowName.text = "+" + String(_loc3_.level);
               this.fruitMC.afetrLabel.text = _loc3_.name;
               this.fruitMC.afterName.text = "+" + String((_loc4_ as DevilFruit).level);
            }
         }
         else
         {
            this.fruitMC.newSlot.setItem(null,false,false);
            this.fruitMC.afterSlot.setItem(null,false,false);
            this.fruitMC.nowLabel.text = "";
            this.fruitMC.nowName.text = "";
            this.fruitMC.afetrLabel.text = "";
            this.fruitMC.afterName.text = "";
         }
      }
      
      private function getSlotItem(param1:Item, param2:*) : SlotItem
      {
         var _loc3_:SlotItem = new SlotItem();
         _loc3_.dragSourceType = DragSourceTypeLib.HEROES_PANEL_FRUIT_INLAY;
         if(param1 == null)
         {
            return _loc3_;
         }
         _loc3_.num = param1.item_num;
         _loc3_.item = param1;
         return _loc3_;
      }
      
      private function selectFruit(param1:BaseEvent) : void
      {
         this.flag = true;
         this.selectSlot = param1.data as Slot;
         this.movieID = SlotItem(this.selectSlot.slotItem).item.item_id;
         this.fruitMC.fuseBtn.filters = [];
         this.fruitMC.fuseBtn.enabled = true;
         var _loc2_:int = 0;
         while(_loc2_ < this.fruitBagMC.arr.length)
         {
            this.fruitBagMC.arr[_loc2_].select = false;
            _loc2_++;
         }
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshData(this._items);
      }
      
      private function openBagHandler(param1:MouseEvent) : void
      {
         this._heroID && dispatchEvent(new Event(OPENBAGDATA));
      }
      
      public function setBagData(param1:Array, param2:int) : void
      {
         var _loc3_:String = null;
         this._items = param1;
         this._selectIndex = param2;
         if(param2 == 1 || param2 == 11)
         {
            _loc3_ = Globalization.getString("treasureSmith.41");
         }
         else if(param2 == 2)
         {
            _loc3_ = Globalization.getString("Strengthen.105");
         }
         else if(param2 == 5 || param2 == 7)
         {
            _loc3_ = Globalization.getString("Strengthen.114");
         }
         else if(param2 == 10)
         {
            _loc3_ = Globalization.getString("Strengthen.173");
         }
         else
         {
            _loc3_ = Globalization.getString("Strengthen.62");
         }
         this.equipMC.title.text = _loc3_;
         this.equipMC.btn_page.visible = true;
         this.equipMC.btn_bag.isCheck = true;
         this.equipMC.btn_bag.buttonMode = false;
         this._selectItem = 0;
         this._heroID = 0;
         this.equipMC.btn_page.init(this.equipMC.btn_page.currentPage,Math.ceil(param1.length / 8));
         this.freshData(this._items);
      }
      
      private function freshData(param1:Array) : void
      {
         var _loc5_:SlotItem = null;
         var _loc6_:EquipSlot = null;
         var _loc2_:int = int(this.equipMC.btn_page.currentPage);
         var _loc3_:int = (_loc2_ - 1) * 8;
         var _loc4_:int = _loc2_ * 8;
         this.equipMC.box.clearAllChild(this.equipMC.box);
         while(_loc3_ < _loc4_)
         {
            _loc5_ = new SlotItem();
            if(param1[_loc3_])
            {
               _loc6_ = new EquipSlot();
               if(this._selectIndex == 1 || this._selectIndex == 11)
               {
                  this.showIcon(_loc6_,TreasureItem(param1[_loc3_]));
               }
               else if(this._selectIndex == 2)
               {
                  this.showIcon(_loc6_,FashionDress(param1[_loc3_]));
               }
               else if(this._selectIndex == 5 || this._selectIndex == 7)
               {
                  this.showIcon(_loc6_,DevilFruit(param1[_loc3_]),0,this._selectIndex);
               }
               else if(this._selectIndex == 10)
               {
                  this.showIcon(_loc6_,PartnerDress(param1[_loc3_]));
               }
               else
               {
                  this.showIcon(_loc6_,Equipment(param1[_loc3_]));
               }
               this.equipMC.box.addChild(_loc6_);
            }
            _loc3_++;
         }
      }
      
      public function setHeroData(param1:HeroData, param2:int = 0, param3:int = 0, param4:int = 0) : void
      {
         var _loc5_:Array = null;
         var _loc6_:DevilFruit = null;
         var _loc7_:DevilFruit = null;
         var _loc8_:DevilFruit = null;
         var _loc9_:String = null;
         var _loc10_:int = 0;
         var _loc11_:uint = 0;
         var _loc12_:Item = null;
         var _loc13_:EquipSlot = null;
         if(param2 == 4)
         {
            _loc5_ = [];
            if(param1)
            {
               _loc6_ = param1.getFruitAt(0);
               _loc7_ = param1.getFruitAt(1);
               _loc8_ = param1.getFruitAt(2);
            }
            _loc5_.push(_loc6_,_loc7_,_loc8_);
            if(param4 == 1)
            {
               this.movieID = 0;
            }
            this.slectHero && this.fruitMC.setData(_loc5_,this.slectHero,param3,this.movieID);
         }
         else
         {
            this._heroID = param1.hid;
            if(param2 == 1 || param2 == 11)
            {
               _loc9_ = Globalization.getString("Strengthen.98");
            }
            else if(param2 == 2)
            {
               _loc9_ = Globalization.getString("Strengthen.104");
            }
            else if(param2 == 5 || param2 == 7)
            {
               _loc9_ = Globalization.getString("Strengthen.137");
            }
            else if(param2 == 10)
            {
               _loc9_ = Globalization.getString("Strengthen.173");
            }
            else
            {
               _loc9_ = Globalization.getString("Strengthen.51");
            }
            this.equipMC.title.text = _loc9_;
            this.equipMC.btn_page.visible = false;
            this.equipMC.btn_bag.isCheck = false;
            this.equipMC.btn_bag.buttonMode = true;
            this._selectItem = 0;
            this.equipMC.btn_page.init(1,1);
            this.equipMC.box.clearAllChild(this.equipMC.box);
            if(param2 == 1 || param2 == 11)
            {
               _loc10_ = int(param1.treasureList.length);
            }
            else if(param2 == 2)
            {
               _loc10_ = int(param1.dressList.length);
            }
            else if(param2 == 5 || param2 == 7)
            {
               _loc10_ = int(param1.devilFruitList.length);
            }
            else if(param2 == 10)
            {
               _loc10_ = int(param1.partnerDressList.length);
            }
            else
            {
               _loc10_ = int(param1.equipsList.length);
            }
            _loc11_ = 0;
            while(_loc11_ < _loc10_)
            {
               if(param2 == 1 || param2 == 11)
               {
                  _loc12_ = TreasureItem(param1.treasureList[_loc11_]);
               }
               else if(param2 == 2)
               {
                  _loc12_ = FashionDress(param1.dressList[_loc11_]);
               }
               else if(param2 == 5 || param2 == 7)
               {
                  _loc12_ = DevilFruit(param1.devilFruitList[_loc11_]);
               }
               else if(param2 == 10)
               {
                  _loc12_ = PartnerDress(param1.partnerDressList[_loc11_]);
               }
               else
               {
                  _loc12_ = Equipment(param1.equipsList[_loc11_]);
               }
               _loc13_ = new EquipSlot();
               this.showIcon(_loc13_,_loc12_,param1.hid,param2);
               this.equipMC.box.addChild(_loc13_);
               _loc11_++;
            }
            this._items = [];
         }
      }
      
      private function showIcon(param1:EquipSlot, param2:Item, param3:int = 0, param4:* = 0) : void
      {
         var _loc5_:SlotItem = null;
         var _loc6_:int = 0;
         param1.txt_name.text = "";
         if(param2 == null)
         {
            return;
         }
         if(this._selectItem == param2.item_id)
         {
            param1.filters = [FilterLib.glow_inner_0xFF9900];
         }
         _loc5_ = new SlotItem();
         _loc5_.item = param2;
         param1.name = param2.item_id.toString();
         if(param2.template is Template_DevilFruit)
         {
            if(param3 != 0)
            {
               param1.setData(_loc5_,true,param3,param4);
            }
            else
            {
               param1.setData(_loc5_,true,0,param4);
            }
         }
         else
         {
            param1.setData(_loc5_,true,0,param4);
         }
         if(param2.template is Template_Equipment)
         {
            _loc6_ = int(Equipment(param2).reinforce_level);
         }
         else if(param2.template is Template_Treasure)
         {
            _loc6_ = int(TreasureItem(param2).reinforce_level);
         }
         else if(param2.template is Template_Dress)
         {
            _loc6_ = int(FashionDress(param2).reinforce_level);
         }
         else if(param2.template is Template_PartnerDress)
         {
            _loc6_ = int(PartnerDress(param2).reinforce_level);
         }
         else if(param4 == 5)
         {
            _loc6_ = int(DevilFruit(param2).level);
         }
         else if(param4 == 7)
         {
            _loc6_ = int(DevilFruit(param2).evo_level);
         }
         else
         {
            _loc6_ = int(DevilFruit(param2).level);
         }
         param1.txt_name.text = param2.name;
         if(param4 == 7)
         {
            EquipSlot(param1).txt_refore.x = 67;
            param1.txt_refore.text = "Lv." + _loc6_;
         }
         else
         {
            EquipSlot(param1).txt_refore.x = 82;
            param1.txt_refore.text = "+" + _loc6_;
         }
         param1.addEventListener(MouseEvent.CLICK,this.clickHandler);
      }
      
      public function changeTab(param1:int, param2:int) : void
      {
         var nameStr:String = null;
         var index:int = param1;
         var vip:int = param2;
         if(index == 4)
         {
            this.equipMC.visible = false;
            this.fruitBagMC.visible = true;
            this.fruitMC.visible = true;
            this.fruitBagMC.setBagData(MainData.getInstance().bagData.userBag);
            this.setHeroData(MainData.getInstance().groupData.getHeroDataByHeroID(this.slectHero),index);
         }
         else
         {
            this.equipMC.visible = true;
            this.fruitBagMC.visible = false;
            this.fruitMC.visible = false;
            if(index == 1 || index == 11)
            {
               nameStr = Globalization.getString("Strengthen.98");
            }
            else if(index == 2)
            {
               nameStr = Globalization.getString("Strengthen.104");
            }
            else if(index == 5 || index == 7)
            {
               nameStr = Globalization.getString("Strengthen.137");
            }
            else if(index == 10)
            {
               nameStr = Globalization.getString("Strengthen.173");
            }
            else
            {
               nameStr = Globalization.getString("Strengthen.51");
            }
            this.equipMC.title.text = nameStr;
            this._heroID && this.setHeroData(MainData.getInstance().groupData.getHeroDataByHeroID(this._heroID),index);
            this.equipMC.notice.visible = Boolean(index == 3);
            this.equipMC.transferFruit.visible = Boolean(index == 5);
            this._selectIndex = index;
            if(vip >= 1)
            {
               this.equipMC.transferBj.y = 12;
               this.equipMC.openTransferSp.visible = false;
            }
            else
            {
               this.equipMC.transferBj.y = 0;
               this.equipMC.openTransferSp.visible = true;
            }
            if(this._heroID != 0)
            {
               return;
            }
            if(index == 1 || index == 11)
            {
               this.setBagData(MainData.getInstance().bagData.userBag.getItemsByCondition(function conditionFun(param1:Item):Boolean
               {
                  return param1.template is ITreasureInterface;
               }),index);
            }
            else if(index == 2)
            {
               this.setBagData(MainData.getInstance().bagData.userBag.getItemsByCondition(function conditionFun(param1:Item):Boolean
               {
                  return param1.template is IDressInterface;
               }),index);
            }
            else if(index == 5 || index == 7)
            {
               this.setBagData(MainData.getInstance().bagData.userBag.getItemsByCondition(function conditionFun(param1:Item):Boolean
               {
                  return param1.template is IDevilFruitInterface;
               }),index);
            }
            else if(index == 10)
            {
               this.setBagData(MainData.getInstance().bagData.userBag.getItemsByCondition(function conditionFun(param1:Item):Boolean
               {
                  return param1.template is IPartnerDress;
               }),index);
            }
            else
            {
               this.setBagData(MainData.getInstance().bagData.userBag.getItemsByCondition(function conditionFun(param1:Item):Boolean
               {
                  return param1.template is IEquipmentInterface;
               }),index);
            }
         }
      }
      
      public function freshEquipInfo(param1:Item, param2:int = 0) : void
      {
         var _loc4_:int = 0;
         var _loc3_:EquipSlot = this.equipMC.box.getChildByName(String(param1.item_id)) as EquipSlot;
         if(!_loc3_)
         {
            return;
         }
         if(param2 == 2)
         {
            _loc4_ = int(FashionDress(param1)._reinforce_level);
         }
         else if(param2 == 5)
         {
            _loc4_ = int(DevilFruit(param1).level);
         }
         else if(param2 == 7)
         {
            _loc4_ = int(DevilFruit(param1).evo_level);
         }
         else if(param2 == 10)
         {
            _loc4_ = int(PartnerDress(param1).reinforce_level);
         }
         else if(param2 == 11)
         {
            _loc4_ = int(TreasureItem(param1).reinforce_level);
         }
         else
         {
            _loc4_ = param2 == 1 ? int(TreasureItem(param1).reinforce_level) : int(Equipment(param1).reinforce_level);
         }
         if(param2 == 7)
         {
            EquipSlot(_loc3_).txt_refore.x = 67;
            EquipSlot(_loc3_).txt_refore.text = "Lv." + _loc4_;
         }
         else
         {
            EquipSlot(_loc3_).txt_refore.x = 82;
            EquipSlot(_loc3_).txt_refore.text = "+" + _loc4_;
         }
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         var _loc5_:SelectWeaponEvent = null;
         param1.stopImmediatePropagation();
         var _loc2_:EquipSlot = this.equipMC.box.getChildByName(this._selectItem.toString()) as EquipSlot;
         this._selectItem && _loc2_ && (_loc2_.filters = []);
         this._selectItem = int(param1.currentTarget.name);
         param1.currentTarget.filters = [FilterLib.glow_inner_0xFF9900];
         var _loc3_:EquipSlot = param1.currentTarget as EquipSlot;
         var _loc4_:SlotItem = SlotItem(_loc3_._slotItem);
         if((Boolean(_loc4_)) && Boolean(_loc4_.item))
         {
            _loc5_ = new SelectWeaponEvent(SelectWeaponEvent.SELECT_WEAPON);
            _loc5_.item = _loc4_.item;
            dispatchEvent(_loc5_);
         }
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         switch(param1)
         {
            case DragManager.DROP:
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      public function showRapidWayBtn(param1:String) : void
      {
         if(CheckRapidWayOpen.checkModuleRapidWay(param1))
         {
            this.equipMC.addChild(this.equipMC.rapidWayBtn);
            this._rapidModuleName = param1;
            if(param1 == ModuleName.TREASURE_BLACKSMITH)
            {
               this.equipMC.rapidWayBtn.text = Globalization.getString("Strengthen.136");
            }
            else if(param1 == ModuleName.module_SplitEquip)
            {
               this.equipMC.rapidWayBtn.text = Globalization.getString("bag.73");
            }
            else
            {
               this.equipMC.rapidWayBtn.text = Globalization.getString("blackSmith.18");
            }
         }
         else
         {
            this.equipMC.rapidWayBtn.parent && this.equipMC.rapidWayBtn.parent.removeChild(this.equipMC.rapidWayBtn);
         }
      }
   }
}

