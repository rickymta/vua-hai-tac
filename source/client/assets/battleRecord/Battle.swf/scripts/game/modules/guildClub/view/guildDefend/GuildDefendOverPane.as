package game.modules.guildClub.view.guildDefend
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.GlobalDataManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.mvc.module.ModulePart;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class GuildDefendOverPane extends ModulePart implements IModulePart
   {
      
      private var _num1:Label;
      
      private var _num2:Label;
      
      private var _num3:Label;
      
      private var _num4:Label;
      
      private var _num5:Label;
      
      private var _itemArr:Array = [];
      
      private var _confirmBtn:Button;
      
      public function GuildDefendOverPane()
      {
         super();
         this.isLive = false;
         this.addUI();
      }
      
      private function addUI() : void
      {
         var _loc11_:UISkin = null;
         var _loc16_:Sprite = null;
         var _loc19_:Slot = null;
         var _loc1_:Sprite = new Sprite();
         _loc1_.graphics.beginFill(0,0.3);
         _loc1_.graphics.drawRect(0,0,Core.stgW,Core.stgH);
         this.addChild(_loc1_);
         var _loc2_:Sprite = new Sprite();
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc3_.setSize(1000,240);
         _loc2_.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("guildDefendOverTitle");
         _loc4_.x = _loc3_.width - _loc4_.width >> 1;
         _loc4_.y = -34;
         _loc2_.addChild(_loc4_);
         var _loc5_:Sprite = new Sprite();
         _loc5_.x = 50;
         _loc5_.y = 68;
         _loc2_.addChild(_loc5_);
         var _loc6_:Label = new Label(MainData.getInstance().userData.guild_name,TextFormatLib.format_0xFFB932_14px_center);
         _loc5_.addChild(_loc6_);
         var _loc7_:UISkin = UIManager.getUISkin("icon_bg");
         _loc7_.y = 20;
         _loc5_.addChild(_loc7_);
         var _loc8_:Icon = new Icon();
         var _loc9_:int = GlobalDataManager.instance.heroInfo.guildIcon;
         _loc8_.setData(UrlManager.getEmblemUrl(_loc9_));
         _loc8_.y = 20;
         _loc5_.addChild(_loc8_);
         var _loc10_:UISkin = UIManager.getUISkin("guildDefendOver2");
         _loc10_.x = 185;
         _loc10_.y = 42;
         _loc2_.addChild(_loc10_);
         _loc11_ = UIManager.getUISkin("guildDefendOver3");
         _loc11_.x = 170;
         _loc11_.y = 78;
         _loc2_.addChild(_loc11_);
         var _loc12_:UISkin = UIManager.getUISkin("guildDefendOver4");
         _loc12_.x = 145;
         _loc12_.y = 115;
         _loc2_.addChild(_loc12_);
         var _loc13_:UISkin = UIManager.getUISkin("guildDefendOver5");
         _loc13_.x = 572;
         _loc13_.y = 42;
         _loc2_.addChild(_loc13_);
         var _loc14_:UISkin = UIManager.getUISkin("guildDefendOver6");
         _loc14_.x = 540;
         _loc14_.y = 78;
         _loc2_.addChild(_loc14_);
         var _loc15_:UISkin = UIManager.getUISkin("guildDefendOver7");
         _loc15_.x = 508;
         _loc15_.y = 115;
         _loc2_.addChild(_loc15_);
         this._num1 = new Label("345",TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF]);
         this._num1.x = 270;
         this._num1.y = 40;
         _loc2_.addChild(this._num1);
         this._num2 = new Label("3",TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF]);
         this._num2.x = 255;
         this._num2.y = 76;
         _loc2_.addChild(this._num2);
         this._num3 = new Label("4524",TextFormatLib.format_0xFDE0FF_20px,[FilterLib.glow_0xE000A9]);
         this._num3.x = 675;
         this._num3.y = 40;
         _loc2_.addChild(this._num3);
         this._num4 = new Label("432543",TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF]);
         this._num4.x = 622;
         this._num4.y = 76;
         _loc2_.addChild(this._num4);
         this._num5 = new Label("24352",TextFormatLib.format_0xE0FFFE_20px,[FilterLib.glow_0x00A8FF]);
         this._num5.x = 590;
         this._num5.y = 115;
         _loc2_.addChild(this._num5);
         _loc16_ = new Sprite();
         _loc16_.x = 230;
         _loc16_.y = 115;
         _loc2_.addChild(_loc16_);
         var _loc17_:int = 0;
         while(_loc17_ < 3)
         {
            _loc19_ = new Slot();
            _loc19_.x = _loc17_ * 60;
            _loc16_.addChild(_loc19_);
            this._itemArr.push(_loc19_);
            _loc17_++;
         }
         var _loc18_:UISkin = UIManager.getUISkin("guildDefendOver1");
         _loc18_.x = 660;
         _loc18_.y = -4;
         _loc2_.addChild(_loc18_);
         this._confirmBtn = new Button(Globalization.queding,null,70);
         this._confirmBtn.x = 1000 - this._confirmBtn.x >> 1;
         this._confirmBtn.x -= 25;
         this._confirmBtn.y = 190;
         _loc2_.addChild(this._confirmBtn);
         this._confirmBtn.addEventListener(MouseEvent.CLICK,this.onClickBtn);
         _loc2_.x = Core.stgW - 1000 >> 1;
         _loc2_.y = Core.stgH - 240 >> 1;
      }
      
      private function onClickBtn(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.GUILD_DEFEND_OVER_MODULE,ModuleParams.act_Close);
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      override public function show(param1:Object) : void
      {
         var _loc5_:* = undefined;
         var _loc6_:Slot = null;
         var _loc7_:SlotTemplete = null;
         if(!param1)
         {
            this.close();
            return;
         }
         this._num1.text = param1.rank;
         this._num2.text = param1.damage;
         var _loc2_:Object = param1.reward;
         var _loc3_:Object = _loc2_.item;
         var _loc4_:int = 0;
         for(_loc5_ in _loc3_)
         {
            _loc6_ = this._itemArr[_loc4_];
            _loc7_ = new SlotTemplete();
            _loc7_.tempID = _loc5_;
            _loc7_.num = int(_loc3_[_loc5_]);
            _loc6_.setItem(_loc7_,false,false,false,false);
            _loc4_++;
         }
         this._num3.text = _loc2_.techPoint;
         this._num4.text = _loc2_.belly;
         this._num5.text = _loc2_.prestige;
      }
   }
}

