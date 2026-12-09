package gemInlay.proxy
{
   import com.greensock.TweenLite;
   import flash.display.Bitmap;
   import game.data.MainData;
   import game.data.bag.BagsData;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IGemInterface;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.Gem;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import gemInlay.config.GemInlayManager;
   import game.items.framework.templates.Template_Gem;
   import util.Globalization;
   import util.NumberOfImageGenerater;
   
   public class GemInlayProxy extends Proxy
   {
      
      public static const NAME:String = "GemInlayProxy";
      
      public var flag:Boolean = true;
      
      private var _equipment:Equipment;
      
      private var _gem:Gem;
      
      private var _index:int;
      
      private var _tarGem:Gem;
      
      private var reEnchaseGemID:int;
      
      private var reEnchaseequID:int;
      
      private var htid:int;
      
      public function GemInlayProxy()
      {
         super(NAME);
      }
      
      public function pourExp(param1:int) : void
      {
         this._gem = ItemManager.getInstance().getItemInstanceByID(param1) as Gem;
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_POUR_EXP_TO_GEM,this.pourExpResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_POUR_EXP_TO_GEM,new SocketCallback(NetConst.SC_POUR_EXP_TO_GEM),param1);
      }
      
      private function pourExpResult(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_POUR_EXP_TO_GEM,this.pourExpResult);
         if(!param1.data.levelup_success)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("gem.14")});
            return;
         }
         Object(this._gem).exp = Number(Object(this._gem).exp) + Number(param1.data.cost_exp);
         sendNotification(NoticeConst.SC_GEMINLAY_FUSE);
         MainData.getInstance().userData.gem_exp = MainData.getInstance().userData.gem_exp - param1.data.cost_exp;
         sendNotification(NoticeConst.SC_GEM_AUTO_POUR);
         this.sendChange();
      }
      
      public function buyExp(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BUY_GEM_EXP,this.buyExpResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BUY_GEM_EXP,new SocketCallback(NetConst.SC_BUY_GEM_EXP,[param1.needGold,param1.getExp]),param1.gradeId);
      }
      
      private function buyExpResult(param1:SocketDataEvent) : void
      {
         var needGold:int;
         var getExp:int;
         var _removeTC:Function;
         var num:Bitmap = null;
         var event:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_BUY_GEM_EXP,this.buyExpResult);
         needGold = int(event.callbackParames[0]);
         getExp = int(event.callbackParames[1]);
         if(event.data == "ok")
         {
            _removeTC = function():void
            {
               num.parent && num.parent.removeChild(num);
            };
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - needGold;
            MainData.getInstance().userData.gem_exp = MainData.getInstance().userData.gem_exp + getExp;
            sendNotification(NoticeConst.SC_BUY_GEM_EXP);
            num = Core.topView.addChild(new Bitmap(NumberOfImageGenerater.generate(getExp,NumberOfImageGenerater.TYPE_LU,0,true))) as Bitmap;
            num.x = Core.stgW - num.width >> 1;
            num.y = (Core.stgH - num.height >> 1) - 100;
            TweenLite.to(num,2,{
               "y":num.y - 40,
               "delay":0.5,
               "alpha":0,
               "onComplete":_removeTC
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("user.29"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function fuseAll(param1:int) : void
      {
         this._gem = ItemManager.getInstance().getItemInstanceByID(param1) as Gem;
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_FUSEALL,this.fuseAllResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FUSEALL,new SocketCallback(NetConst.CS_FUSEALL),param1);
      }
      
      private function fuseAllResult(param1:SocketDataEvent) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc6_:Item = null;
         var _loc7_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_FUSEALL,this.fuseAllResult);
         if(param1.error != "ok")
         {
            throw new Error("fuse All error!");
         }
         var _loc2_:BagsData = MainData.getInstance().bagData;
         var _loc3_:Array = [];
         for(_loc4_ in param1.data.bag_modify)
         {
            _loc6_ = _loc2_.getGridItem(_loc4_);
            if(_loc6_)
            {
               _loc3_.push(_loc6_.item_id);
            }
         }
         Object(this._gem).exp = Number(param1.data.fuse_item);
         if(Number(param1.data.gem_exp_refund) > 0)
         {
            MainData.getInstance().userData.gem_exp = MainData.getInstance().userData.gem_exp + int(param1.data.gem_exp_refund);
         }
         sendNotification(NoticeConst.SC_ENCHASE,_loc3_);
         for(_loc5_ in param1.data.bag_modify)
         {
            _loc7_ = ItemFactory.creatItem(param1.data.bag_modify[_loc5_]);
            _loc2_.setGridItem(_loc5_,_loc7_);
         }
         sendNotification(NoticeConst.SC_GEMINLAY_FUSE);
         this.sendChange();
      }
      
      public function fuse(param1:Array) : void
      {
         this._tarGem = ItemManager.getInstance().getItemInstanceByID(param1[1]) as Gem;
         this._gem = ItemManager.getInstance().getItemInstanceByID(param1[0]) as Gem;
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_FUSE,this.fuseResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FUSE,new SocketCallback(NetConst.CS_FUSE),param1[0],param1[1]);
      }
      
      private function fuseResult(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_FUSE,this.fuseResult);
         if(param1.error != "ok")
         {
            throw new Error("fuse error!");
         }
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc2_:BagsData = MainData.getInstance().bagData;
         if(param1.data == true)
         {
            _loc9_ = Number(Object(this._gem).exp) + Number(Object(this._tarGem).exp) + Number(this._tarGem.baseValue);
            _loc10_ = GemInlayManager.totalExpForLevel(this._gem,GemInlayManager.levelCap(this._gem));
            if(Template_Gem(this._gem.template).maxLevel > 1 && _loc9_ > _loc10_)
            {
               MainData.getInstance().userData.gem_exp = MainData.getInstance().userData.gem_exp + int(_loc9_ - _loc10_);
               _loc9_ = _loc10_;
            }
            Object(this._gem).exp = _loc9_;
            _loc2_.setGridItem(_loc2_.userBag.getItemGid(this._tarGem),null);
            sendNotification(NoticeConst.SC_ENCHASE);
            sendNotification(NoticeConst.SC_GEMINLAY_FUSE);
            this.sendChange();
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.rongheshibai});
         }
      }
      
      public function split(param1:Array, param2:Function = null) : void
      {
         this._equipment = ItemManager.getInstance().getItemInstanceByID(param1[0]) as Equipment;
         this._index = 0;
         if(param2 != null)
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.CS_Split,param2);
         }
         else
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.CS_Split,this.splitResult);
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_Split,new SocketCallback(NetConst.CS_Split,[this._equipment]),param1[0],param1[1]);
      }
      
      private function splitResult(param1:SocketDataEvent) : void
      {
         var _loc3_:* = undefined;
         if(param1.error != "ok")
         {
            throw new Error("split error!");
         }
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_Split,this.splitResult);
         if(param1.data is Array)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("gem.1")});
            return;
         }
         ((param1.callbackParames[0] as Equipment).arm_enchanse as Vector.<Gem>).splice(0,1);
         var _loc2_:BagsData = MainData.getInstance().bagData;
         for(_loc3_ in param1.data)
         {
            _loc2_.setGridItem(_loc3_,ItemFactory.creatItem(param1.data[_loc3_]));
         }
         sendNotification(NoticeConst.SC_ENCHASE);
         sendNotification(NoticeConst.SC_GEMINLAY_FUSE);
         this.sendChange();
      }
      
      public function enchase(param1:Array) : void
      {
         this._equipment = ItemManager.getInstance().getItemInstanceByID(param1[0]) as Equipment;
         this._gem = ItemManager.getInstance().getItemInstanceByID(param1[1]) as Gem;
         this._index = 0;
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_ENCHASE,this.enchaseResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ENCHASE,new SocketCallback(NetConst.CS_ENCHASE,[this._equipment]),param1[0],param1[1],param1[2]);
      }
      
      private function enchaseResult(param1:SocketDataEvent) : void
      {
         var _loc2_:BagsData = null;
         if(param1.error != "ok")
         {
            throw new Error("enchase error!");
         }
         if(param1.data == true)
         {
            ((param1.callbackParames[0] as Equipment).arm_enchanse as Vector.<Gem>)[0] = this._gem;
            _loc2_ = MainData.getInstance().bagData;
            _loc2_.setGridItem(_loc2_.userBag.getItemGid(this._gem),null);
            sendNotification(NoticeConst.SC_ENCHASE);
            sendNotification(NoticeConst.SC_GEMINLAY_FUSE);
            this.sendChange();
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.xiangqianshibai});
         }
      }
      
      public function replace(param1:Array) : void
      {
         var _loc2_:Equipment = param1[0];
         var _loc3_:Gem = param1[1];
         if(_loc2_.arm_enchanse.length >= 1)
         {
            this.reEnchaseGemID = _loc3_.item_id;
            this.reEnchaseequID = _loc2_.item_id;
            this.split([_loc2_.item_id,1],this.reEnchase);
         }
         else
         {
            this.enchase([_loc2_.item_id,_loc3_.item_id,1]);
         }
      }
      
      private function reEnchase(param1:SocketDataEvent) : void
      {
         var _loc3_:* = undefined;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_Split,this.reEnchase);
         if(param1.data is Array)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("gem.1")});
            return;
         }
         ((param1.callbackParames[0] as Equipment).arm_enchanse as Vector.<Gem>).splice(0,1);
         var _loc2_:BagsData = MainData.getInstance().bagData;
         for(_loc3_ in param1.data)
         {
            _loc2_.setGridItem(_loc3_,ItemFactory.creatItem(param1.data[_loc3_]));
         }
         this.enchase([this.reEnchaseequID,this.reEnchaseGemID,1]);
      }
      
      public function set herotid(param1:int) : void
      {
         this.htid = param1;
      }
      
      private function sendChange() : void
      {
         if(this.htid != 0)
         {
            this.sendNotification(NoticeConst.GEM_CHANGE,this.htid);
         }
      }
      
      public function exchangeGem(param1:Object) : void
      {
         this.flag = param1.flag;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GEM_ALLEXCHANGE,this.onAllGemExchange);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GEM_EXCHANGE,new SocketCallback(NetConst.RE_GEM_ALLEXCHANGE,[param1.num]),[param1.srcItemIds],param1.targetTempId);
      }
      
      public function onAllGemExchange(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:* = undefined;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:Item = null;
         var _loc8_:int = 0;
         var _loc9_:Object = null;
         if(param1.data.exchange_success)
         {
            _loc2_ = param1.data.bag_modify;
            for(_loc3_ in _loc2_)
            {
               _loc7_ = ItemFactory.creatItem(_loc2_[_loc3_]);
               MainData.getInstance().bagData.setGridItem(_loc3_,_loc7_);
            }
            sendNotification(NoticeConst.SC_GEMINLAY_FUSE);
            _loc4_ = [];
            _loc5_ = this.getGemFromUserBag();
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               if(Gem(_loc5_[_loc6_]).exp == 0 && Gem(_loc5_[_loc6_]).quality == 6)
               {
                  _loc4_.push(Gem(_loc5_[_loc6_]));
               }
               _loc6_++;
            }
            if(this.flag)
            {
               this.flag = false;
               _loc8_ = int(param1.callbackParames[0]);
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("gem.32"),_loc8_),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
            if(_loc4_.length > 0)
            {
               _loc9_ = {
                  "srcItemIds":Gem(_loc4_[0]).item_id,
                  "targetTempId":int("42005"),
                  "flag":false
               };
               this.exchangeGem(_loc9_);
            }
         }
      }
      
      private function getGemFromUserBag() : Array
      {
         var condition:Function = null;
         condition = function(param1:Item):Boolean
         {
            return param1.template is IGemInterface;
         };
         return MainData.getInstance().bagData.userBag.getItemsByCondition(condition).sortOn("item_id",Array.NUMERIC);
      }
   }
}

