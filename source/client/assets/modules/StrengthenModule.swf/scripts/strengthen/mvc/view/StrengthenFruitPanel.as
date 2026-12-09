package strengthen.mvc.view
{
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_DevilFruit;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class StrengthenFruitPanel extends UISprite
   {
      
      public static const EVENT_FASHION_STR:String = "EVENT_FASHION_STR";
      
      private var _itemName:Label;
      
      private var _forgeLv:Label;
      
      private var _itemIcon:Slot;
      
      private var _targetName:Label;
      
      private var _targetLv:Label;
      
      private var _targetIcon:Slot;
      
      private var _strengthBtn:Button;
      
      public var fruitItem:DevilFruit;
      
      public var heroId:int;
      
      private var arrow:UISkin;
      
      private var intensify:UISkin;
      
      private var littleSp:UISprite;
      
      private var uiBg:UISkin;
      
      public var costText:Label;
      
      public var costNum:Label;
      
      public var costBellyText:Label;
      
      public var costBellyNum:Label;
      
      private var introLabelTxt:Label;
      
      private var uiBg1:UISkin;
      
      private var notName:Label;
      
      private var notLv:Label;
      
      private var notUI_bg:Label;
      
      public function StrengthenFruitPanel()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc4_:TextFormat = null;
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(206,416);
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("finestrength.5"),TextFormatLib.format_0xebce82_12px);
         _loc2_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.x = 12;
         _loc2_.y = 2;
         _loc2_.width = 180;
         addChild(_loc2_);
         var _loc3_:Label = new Label("",TextFormatLib.format_0xFFED89_12px_center);
         _loc3_.x = 15;
         _loc3_.y = 28;
         _loc3_.wordWrap = true;
         _loc4_ = _loc3_.defaultTextFormat;
         _loc4_.leading = 3;
         _loc3_.defaultTextFormat = _loc4_;
         _loc3_.width = 175;
         addChild(_loc3_);
         _loc3_.text = Globalization.getString("finestrength.6");
         this.intensify = UIManager.getUISkin("strength_peiyu");
         this.arrow = UIManager.getUISkin("arrow_left");
         this.littleSp = new UISprite();
         this.littleSp.addChild(this.intensify);
         this.intensify.x = -2;
         this.intensify.y = -5;
         this.littleSp.addChild(this.arrow);
         this.arrow.y = 20;
         addChild(this.littleSp);
         this.littleSp.x = 77;
         this.littleSp.y = 110;
         this._itemName = new Label("",TextFormatLib.format_0xFFB932_12px);
         this._itemName.autoSize = "center";
         this._itemName.x = 10;
         this._itemName.y = 88;
         this._itemName.width = 70;
         addChild(this._itemName);
         this._forgeLv = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._forgeLv.autoSize = "center";
         this._forgeLv.x = 18;
         this._forgeLv.y = 101;
         this._forgeLv.width = 48;
         addChild(this._forgeLv);
         this._itemIcon = new Slot();
         this._itemIcon.x = 20;
         this._itemIcon.y = 118;
         addChild(this._itemIcon);
         this.notName = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.notName.autoSize = TextFieldAutoSize.RIGHT;
         this.notName.x = 10;
         this.notName.y = 128;
         this.notName.visible = false;
         this.notName.width = 100;
         addChild(this.notName);
         this.notLv = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.notLv.x = 113;
         this.notLv.y = 128;
         this.notLv.visible = false;
         addChild(this.notLv);
         this._targetName = new Label("",TextFormatLib.format_0xFFB932_12px);
         this._targetName.autoSize = "center";
         this._targetName.x = 127;
         this._targetName.y = 88;
         this._targetName.width = 70;
         addChild(this._targetName);
         this._targetLv = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._targetLv.autoSize = "center";
         this._targetLv.x = 136;
         this._targetLv.y = 101;
         this._targetLv.width = 48;
         addChild(this._targetLv);
         this._targetIcon = new Slot();
         this._targetIcon.x = 138;
         this._targetIcon.y = 118;
         addChild(this._targetIcon);
         this.introLabelTxt = new Label("",TextFormatLib.format_0xFFED89_12px_center);
         this.introLabelTxt.x = 40;
         this.introLabelTxt.y = 188;
         this.introLabelTxt.wordWrap = true;
         _loc4_ = this.introLabelTxt.defaultTextFormat;
         _loc4_.leading = 3;
         this.introLabelTxt.defaultTextFormat = _loc4_;
         this.introLabelTxt.width = 140;
         addChild(this.introLabelTxt);
         var _loc5_:UISkin = UIManager.getUISkin("key_value_bg");
         _loc5_.setSize(160,20);
         _loc5_.x = 18;
         _loc5_.y = 264;
         addChild(_loc5_);
         this.costText = new Label(Globalization.getString("finestrength.7"),TextFormatLib.format_0xFFB932_12px);
         this.costText.x = 22;
         this.costText.y = 264;
         addChild(this.costText);
         this.costNum = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.costNum.autoSize = "center";
         this.costNum.x = 80;
         this.costNum.y = 264;
         this.costNum.width = 100;
         addChild(this.costNum);
         this.uiBg1 = UIManager.getUISkin("key_value_bg");
         this.uiBg1.setSize(160,20);
         this.uiBg1.x = 18;
         this.uiBg1.y = 300;
         addChild(this.uiBg1);
         this.costBellyText = new Label(Globalization.getString("finestrength.8"),TextFormatLib.format_0xFFB932_12px);
         this.costBellyText.x = 22;
         this.costBellyText.y = 300;
         addChild(this.costBellyText);
         this.costBellyNum = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.costBellyNum.autoSize = "center";
         this.costBellyNum.x = 80;
         this.costBellyNum.y = 300;
         this.costBellyNum.width = 100;
         addChild(this.costBellyNum);
         this._strengthBtn = new Button(Globalization.getString("finestrength.17"),TextFormatLib.format_0xFFB932_12px,70,UIManager.getMultiUISkin("button_big"));
         this._strengthBtn.setTextOffset(0,-1);
         this._strengthBtn.x = 70;
         this._strengthBtn.y = 345;
         addChild(this._strengthBtn);
         this._strengthBtn.addEventListener(MouseEvent.CLICK,this.onClickHandler);
         this.notUI_bg = new Label(Globalization.getString("finestrength.4"),TextFormatLib.format_0xFF0000_12px);
         this.notUI_bg.x = 60;
         this.notUI_bg.y = 220;
         this.notUI_bg.visible = false;
         addChild(this.notUI_bg);
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         if(!this.fruitItem)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("finestrength.18"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(Template_DevilFruit(this.fruitItem.template).fine_max_lv <= this.fruitItem.evo_level)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("finestrength.9"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(Template_DevilFruit(this.fruitItem.template).can_fining == "1")
         {
            if(int(this.costNum.text) < int(this.costBellyNum.text))
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("finestrength.16"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            AppFacade.instance.sendNotification(NoticeConst.CS_STRENGTH_FRUIT,{
               "itemID":this.fruitItem.item_id,
               "heroid":this.heroId
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("finestrength.4"),
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
      
      public function changeVisible(param1:Boolean) : void
      {
         this.littleSp.visible = param1;
         this._targetName.visible = param1;
         this._targetLv.visible = param1;
         this._strengthBtn.visible = param1;
         this.costBellyNum.visible = param1;
         this.costBellyText.visible = param1;
         this.uiBg1.visible = param1;
         this.introLabelTxt.visible = param1;
         this._targetIcon.visible = param1;
         this._itemName.visible = param1;
         this._forgeLv.visible = param1;
         this.notName.visible = !param1;
         this.notLv.visible = !param1;
         this.notUI_bg.visible = !param1;
         if(param1)
         {
            this._itemIcon.x = 20;
            this._itemIcon.y = 118;
         }
         else
         {
            this._itemIcon.x = 80;
            this._itemIcon.y = 158;
         }
      }
      
      public function setData(param1:DevilFruit, param2:int) : void
      {
         var _loc3_:SlotItem = null;
         var _loc4_:SlotItem = null;
         var _loc5_:Item = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         this.fruitItem = param1;
         this.heroId = param2;
         if(Template_DevilFruit(param1.template).can_fining == "1")
         {
            this.changeVisible(true);
            _loc3_ = new SlotItem();
            _loc3_.item = param1;
            this._itemIcon.setItem(_loc3_,false,false,false,false);
            this._itemName.text = _loc3_.item.name;
            this._forgeLv.text = "Lv." + DevilFruit(_loc3_.item).evo_level;
            _loc4_ = new SlotItem();
            _loc5_ = param1.clone();
            if(Template_DevilFruit(param1.template).fine_max_lv == param1.evo_level)
            {
               DevilFruit(_loc5_).evo_level = DevilFruit(_loc3_.item).evo_level;
            }
            else
            {
               DevilFruit(_loc5_).evo_level = DevilFruit(_loc3_.item).evo_level + 1;
            }
            _loc4_.item = _loc5_;
            this._targetIcon.setItem(_loc4_,false,false,false,false);
            this._targetName.text = _loc5_.name;
            this._targetLv.text = "Lv." + DevilFruit(_loc5_).evo_level;
            _loc6_ = int(Template_DevilFruit(param1.template).fine_cost_materal[param1.evo_level]);
            if(_loc6_ == 0)
            {
               _loc7_ = Template_DevilFruit(param1.template).fine_cost_materal.length - 1;
               _loc6_ = int(Template_DevilFruit(param1.template).fine_cost_materal[_loc7_]);
            }
            this.costBellyNum.text = String(_loc6_);
            this.introLabelTxt.text = StringUtil.substitute(Globalization.getString("finestrength.10"),param1.name,Template_DevilFruit(param1.template).fine_max_lv);
         }
         else
         {
            this.changeVisible(false);
            _loc3_ = new SlotItem();
            _loc3_.item = param1;
            this._itemIcon.setItem(_loc3_,false,false,false,false);
            this.notName.text = _loc3_.item.name;
            this.notLv.text = "Lv." + DevilFruit(_loc3_.item).evo_level;
         }
      }
      
      public function clearData() : void
      {
         this.changeVisible(true);
         this.fruitItem = null;
         this._itemIcon.clearInfo();
         this._targetIcon.clearInfo();
         this.costBellyNum.text = "";
         this.introLabelTxt.text = "";
         this._targetName.text = "";
         this._targetLv.text = "";
         this._itemName.text = "";
         this._forgeLv.text = "";
      }
      
      public function setNum(param1:Object) : void
      {
         this.costNum.text = String(param1);
      }
   }
}

